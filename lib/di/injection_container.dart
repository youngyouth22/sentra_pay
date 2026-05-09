import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:app_links/app_links.dart';
import 'package:device_info_plus/device_info_plus.dart';

import '../core/network/dio_client.dart';
import '../core/local_storage/local_storage_service.dart';
import '../core/services/camara/camara_service.dart';

import '../features/auth/data/datasources/auth_remote_data_source.dart';
import '../features/auth/data/datasources/kyc_remote_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/data/repositories/kyc_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/repositories/kyc_repository.dart';
import '../features/auth/domain/usecases/bind_device_usecase.dart';
import '../features/auth/domain/usecases/check_kyc_usecase.dart';
import '../features/auth/domain/usecases/init_silent_verify_usecase.dart';
import '../features/auth/domain/usecases/verify_silent_auth_usecase.dart';
import '../features/auth/domain/usecases/auto_fill_kyc_usecase.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/presentation/bloc/kyc_bloc.dart';
import '../features/auth/presentation/bloc/sandbox_cubit.dart';

import '../features/trust/data/datasources/trust_remote_data_source.dart';
import '../features/trust/data/repositories/trust_repository_impl.dart';
import '../features/trust/domain/repositories/trust_repository.dart';
import '../features/trust/domain/usecases/evaluate_trust_usecase.dart';
import '../features/trust/domain/usecases/report_fraud_usecase.dart';
import '../features/trust/presentation/bloc/trust_bloc.dart';

import '../features/payment/data/datasources/payment_remote_data_source.dart';
import '../features/payment/data/datasources/payment_local_data_source.dart';
import '../features/payment/data/repositories/payment_repository_impl.dart';
import '../features/payment/domain/repositories/payment_repository.dart';
import '../features/payment/domain/usecases/initiate_transaction_usecase.dart';
import '../features/payment/domain/usecases/create_escrow_usecase.dart';
import '../features/payment/domain/usecases/release_escrow_usecase.dart';
import '../features/payment/presentation/bloc/payment_bloc.dart';
import '../core/local_storage/database_helper.dart';

import '../features/security/data/datasources/security_remote_data_source.dart';
import '../features/security/data/repositories/security_repository_impl.dart';
import '../features/security/domain/repositories/security_repository.dart';
import '../features/security/domain/usecases/check_pre_auth_usecase.dart';
import '../features/security/domain/usecases/check_geofence_usecase.dart';
import '../features/security/domain/usecases/check_sim_swap_usecase.dart';
import '../features/security/presentation/bloc/security_bloc.dart';

import '../features/onboarding/presentation/bloc/onboarding_bloc.dart';
import '../core/routing/session_controller.dart';
import '../core/routing/auth_status_notifier.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => AppLinks());
  sl.registerLazySingleton(() => DeviceInfoPlugin());

  //! Features - Sandbox (Demo)
  sl.registerFactory(() => SandboxCubit());

  //! Features - Auth & KYC
  sl.registerLazySingleton(() => AuthBloc(
        initSilentVerifyUseCase: sl(),
        verifySilentAuthUseCase: sl(),
        autoFillKycUseCase: sl(),
        bindDeviceUseCase: sl(),
        checkSimSwapUseCase: sl(),
        appLinks: sl(),
      ));
  sl.registerFactory(() => KycBloc(checkKycUseCase: sl()));

  sl.registerLazySingleton(() => InitSilentVerifyUseCase(sl()));
  sl.registerLazySingleton(() => VerifySilentAuthUseCase(sl()));
  sl.registerLazySingleton(() => BindDeviceUseCase(sl()));
  sl.registerLazySingleton(() => CheckKycUseCase(sl()));
  sl.registerLazySingleton(() => AutoFillKycUseCase(sl()));
  sl.registerLazySingleton(() => CheckSimSwapUseCase(sl()));

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<KycRepository>(
    () => KycRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dioClient: sl(), deviceInfoPlugin: sl()),
  );
  sl.registerLazySingleton<KycRemoteDataSource>(
    () => KycRemoteDataSourceImpl(dioClient: sl()),
  );

  //! Features - Onboarding
  sl.registerFactory(() => OnboardingBloc(localStorageService: sl()));

  //! Features - Trust
  sl.registerFactory(() => TrustBloc(
        evaluateTrustUseCase: sl(),
        reportFraudUseCase: sl(),
      ));
  sl.registerLazySingleton(() => EvaluateTrustUseCase(sl()));
  sl.registerLazySingleton(() => ReportFraudUseCase(sl()));
  sl.registerLazySingleton<TrustRepository>(
    () => TrustRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<TrustRemoteDataSource>(
    () => TrustRemoteDataSourceImpl(dioClient: sl()),
  );

  //! Features - Payment
  sl.registerLazySingleton(() => PaymentBloc(
        initiateTransactionUseCase: sl(),
        createEscrowUseCase: sl(),
        releaseEscrowUseCase: sl(),
        repository: sl(),
      ));
  sl.registerLazySingleton(() => InitiateTransactionUseCase(sl()));
  sl.registerLazySingleton(() => CreateEscrowUseCase(sl()));
  sl.registerLazySingleton(() => ReleaseEscrowUseCase(sl()));
  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<PaymentRemoteDataSource>(
    () => PaymentRemoteDataSourceImpl(dioClient: sl()),
  );
  sl.registerLazySingleton<PaymentLocalDataSource>(
    () => PaymentLocalDataSourceImpl(databaseHelper: sl()),
  );

  //! Features - Security
  sl.registerFactory(() => SecurityBloc(
        checkPreAuthUseCase: sl(),
        checkGeofenceUseCase: sl(),
      ));
  sl.registerLazySingleton(() => CheckPreAuthUseCase(sl()));
  sl.registerLazySingleton(() => CheckGeofenceUseCase(sl()));
  sl.registerLazySingleton<SecurityRepository>(
    () => SecurityRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<SecurityRemoteDataSource>(
    () => SecurityRemoteDataSourceImpl(dioClient: sl()),
  );

  //! Core Services
  sl.registerLazySingleton<CamaraService>(() => MockCamaraServiceImpl());

  //! Core
  sl.registerLazySingleton(() => DioClient(sl()));
  sl.registerLazySingleton(() => LocalStorageService(sl()));
  sl.registerLazySingleton(() => DatabaseHelper.instance);
  final sessionController = SessionController(sl());
  sl.registerLazySingleton(() => sessionController);

  sl.registerLazySingleton(() => AuthStatusNotifier(
        initialStatus: sessionController.isAuthenticated
            ? AuthStatus.authenticated
            : AuthStatus.unauthenticated,
      ));
}
