import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_links/app_links.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/usecases/init_silent_verify_usecase.dart';
import '../../domain/usecases/verify_silent_auth_usecase.dart';
import '../../domain/usecases/auto_fill_kyc_usecase.dart';
import '../../domain/usecases/bind_device_usecase.dart';
import '../../../security/domain/usecases/check_sim_swap_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final InitSilentVerifyUseCase initSilentVerifyUseCase;
  final VerifySilentAuthUseCase verifySilentAuthUseCase;
  final AutoFillKycUseCase autoFillKycUseCase;
  final BindDeviceUseCase bindDeviceUseCase;
  final CheckSimSwapUseCase checkSimSwapUseCase;
  final AppLinks appLinks;

  StreamSubscription<Uri>? _appLinksSubscription;
  String? _currentPhoneNumber;
  String? _expectedState;

  AuthBloc({
    required this.initSilentVerifyUseCase,
    required this.verifySilentAuthUseCase,
    required this.autoFillKycUseCase,
    required this.bindDeviceUseCase,
    required this.checkSimSwapUseCase,
    required this.appLinks,
  }) : super(AuthInitial()) {
    on<InitSilentVerifyEvent>(_onInitSilentVerify);
    on<GiveConsentEvent>(_onGiveConsent);
    on<HandleDeepLinkCallbackEvent>(_onHandleDeepLinkCallback);
    on<BindDeviceEvent>(_onBindDevice);
    on<ResetAuthEvent>((event, emit) => emit(AuthInitial()));

    _initDeepLinkListener();
  }

  void _initDeepLinkListener() {
    _appLinksSubscription = appLinks.uriLinkStream.listen((uri) {
      if (uri.scheme == AppConstants.deepLinkScheme &&
          uri.host == 'auth' &&
          uri.path == '/callback') {
        add(HandleDeepLinkCallbackEvent(uri: uri));
      }
    });
  }

  Future<void> _onInitSilentVerify(
    InitSilentVerifyEvent event,
    Emitter<AuthState> emit,
  ) async {
    // Step 1: Explicitly request user consent as per NaC requirements
    emit(AuthConsentRequired(phoneNumber: event.phoneNumber));
  }

  Future<void> _onGiveConsent(
    GiveConsentEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading(message: 'Initializing Secure Network Session (NaC SIM-Swap check)...'));
    _currentPhoneNumber = event.phoneNumber;

    // Step 2: Check SIM Swap signal early in the onboarding flow (Anti-fraud)
    final simSwapResult = await checkSimSwapUseCase(event.phoneNumber);
    
    final isFraud = await simSwapResult.fold(
      (failure) async {
        // If API fails, we might decide to continue or block based on policy
        return false; 
      },
      (isSwapped) async => isSwapped,
    );

    if (isFraud) {
      emit(const AuthFraudDetected(
        reason: 'A recent SIM swap has been detected on this line. For your security, onboarding is blocked.',
      ));
      return;
    }

    // Step 3: Trigger Number Verification
    emit(const AuthLoading(message: 'Requesting NaC Number Verification...'));
    final result = await initSilentVerifyUseCase(InitSilentVerifyParams(
      phoneNumber: event.phoneNumber,
      redirectUri: AppConstants.redirectUri,
    ));

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (initData) {
        _expectedState = initData.state;
        // The UI will handle opening this URL over the cellular interface
        emit(AuthAwaitingCallback(authorizationUrl: initData.authorizationUrl));
      },
    );
  }

  Future<void> _onHandleDeepLinkCallback(
    HandleDeepLinkCallbackEvent event,
    Emitter<AuthState> emit,
  ) async {
    final code = event.uri.queryParameters['code'];
    final state = event.uri.queryParameters['state'];

    if (code == null || state == null) {
      emit(const AuthError(message: 'Invalid callback parameters'));
      return;
    }

    if (state != _expectedState) {
      emit(const AuthError(message: 'State mismatch (CSRF protection)'));
      return;
    }

    if (_currentPhoneNumber == null) {
      emit(const AuthError(message: 'Phone number context lost'));
      return;
    }

    emit(const AuthLoading(message: 'Verifying identity with Network Operator...'));

    final verifyResult = await verifySilentAuthUseCase(VerifySilentAuthParams(
      phoneNumber: _currentPhoneNumber!,
      code: code,
      state: state,
    ));

    final verifyData = await verifyResult.fold(
      (failure) async {
        if (failure.message.contains('404')) {
          emit(AuthVerificationFailed(message: failure.message));
        } else {
          emit(AuthError(message: failure.message));
        }
        return null;
      },
      (data) async => data,
    );

    if (verifyData == null) return;

    if (verifyData.success && verifyData.verified) {
      emit(const AuthKycAutoFilling(message: 'Retrieving operator-certified profile (NaC KYC Fill-in)...'));
      
      // Step 4: KYC Retrieval with Fallback strategy
      final kycResult = await autoFillKycUseCase(_currentPhoneNumber!);
      
      final userSession = await kycResult.fold(
        (failure) async {
          if (failure.message == 'AUTO_FILL_UNAVAILABLE') {
            emit(const AuthError(message: 'Auto-fill unavailable. Falling back to KYC-Match...'));
            // In a full implementation, we'd navigate to a manual form here.
            return null;
          }
          emit(AuthError(message: 'Identity retrieval failed: ${failure.message}'));
          return null;
        },
        (session) async => session,
      );

      if (userSession == null) return;

      emit(const AuthDeviceBinding(message: 'Securing account via Device Binding (SIM-Swap & Device ID)...'));
      
      final bindResult = await bindDeviceUseCase(BindDeviceParams(
        phoneNumber: _currentPhoneNumber!,
      ));

      await bindResult.fold(
        (failure) async => emit(AuthError(message: failure.message)),
        (_) async => emit(AuthSuccess(userSession: userSession)),
      );
    } else {
      emit(const AuthError(message: 'Network-based verification failed'));
    }
  }

  Future<void> _onBindDevice(
    BindDeviceEvent event,
    Emitter<AuthState> emit,
  ) async {
    if (_currentPhoneNumber == null) {
      emit(const AuthError(message: 'Context lost'));
      return;
    }

    emit(const AuthLoading(message: 'Binding device...'));

    final result = await bindDeviceUseCase(BindDeviceParams(
      phoneNumber: _currentPhoneNumber!,
    ));

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (bindingData) {
        if (bindingData.success) {
          emit(AuthDeviceBound());
        } else {
          emit(const AuthError(message: 'Binding failed'));
        }
      },
    );
  }

  @override
  Future<void> close() {
    _appLinksSubscription?.cancel();
    return super.close();
  }
}
