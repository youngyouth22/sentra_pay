import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/check_kyc_usecase.dart';
import 'kyc_event.dart';
import 'kyc_state.dart';

class KycBloc extends Bloc<KycEvent, KycState> {
  final CheckKycUseCase checkKycUseCase;

  KycBloc({required this.checkKycUseCase}) : super(KycInitial()) {
    on<CheckKycEvent>(_onCheckKyc);
  }

  Future<void> _onCheckKyc(
    CheckKycEvent event,
    Emitter<KycState> emit,
  ) async {
    emit(KycLoading());

    final result = await checkKycUseCase(CheckKycParams(
      phoneNumber: event.phoneNumber,
      fullName: event.fullName,
      idNumber: event.idNumber,
    ));

    result.fold(
      (failure) => emit(KycError(message: failure.message)),
      (kycResult) {
        if (kycResult.verified) {
          emit(KycVerified(result: kycResult));
        } else {
          emit(KycFailed(result: kycResult));
        }
      },
    );
  }
}
