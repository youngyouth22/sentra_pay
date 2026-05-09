import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/evaluate_trust_usecase.dart';
import '../../domain/usecases/report_fraud_usecase.dart';
import 'trust_event.dart';
import 'trust_state.dart';

class TrustBloc extends Bloc<TrustEvent, TrustState> {
  final EvaluateTrustUseCase evaluateTrustUseCase;
  final ReportFraudUseCase reportFraudUseCase;

  TrustBloc({
    required this.evaluateTrustUseCase,
    required this.reportFraudUseCase,
  }) : super(TrustInitial()) {
    on<EvaluateTrustEvent>(_onEvaluateTrust);
    on<ReportFraudEvent>(_onReportFraud);
  }

  Future<void> _onEvaluateTrust(
    EvaluateTrustEvent event,
    Emitter<TrustState> emit,
  ) async {
    emit(TrustLoading());
    final result = await evaluateTrustUseCase(EvaluateTrustParams(
      phoneNumber: event.phoneNumber,
      transactionAmount: event.transactionAmount,
      transactionCurrency: event.transactionCurrency,
      senderPhone: event.senderPhone,
      deviceId: event.deviceId,
    ));
    result.fold(
      (failure) => emit(TrustError(failure.message)),
      (evaluation) => emit(TrustLoaded(evaluation)),
    );
  }

  Future<void> _onReportFraud(
    ReportFraudEvent event,
    Emitter<TrustState> emit,
  ) async {
    emit(TrustLoading());
    final result = await reportFraudUseCase(ReportFraudParams(
      phoneNumber: event.phoneNumber,
      reason: event.reason,
      category: event.category,
    ));
    result.fold(
      (failure) => emit(TrustError(failure.message)),
      (_) => emit(const FraudReported(
        message: 'Nexus Intelligence Updated. Community risk score recalculated.',
      )),
    );
  }
}
