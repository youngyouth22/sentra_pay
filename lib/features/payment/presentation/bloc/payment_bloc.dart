import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/initiate_transaction_usecase.dart';
import '../../domain/usecases/create_escrow_usecase.dart';
import '../../domain/usecases/release_escrow_usecase.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/payment_repository.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final InitiateTransactionUseCase initiateTransactionUseCase;
  final CreateEscrowUseCase createEscrowUseCase;
  final ReleaseEscrowUseCase releaseEscrowUseCase;
  final PaymentRepository repository;

  PaymentBloc({
    required this.initiateTransactionUseCase,
    required this.createEscrowUseCase,
    required this.releaseEscrowUseCase,
    required this.repository,
  }) : super(PaymentInitial()) {
    on<InitiateTransactionEvent>(_onInitiateTransaction);
    on<CreateEscrowEvent>(_onCreateEscrow);
    on<ReleaseEscrowEvent>(_onReleaseEscrow);
    on<LoadTransactionsEvent>(_onLoadTransactions);
    on<ApproveTransactionEvent>(_onApproveTransaction);
  }

  Future<void> _onInitiateTransaction(
    InitiateTransactionEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentLoading());
    final result = await initiateTransactionUseCase(
      InitiateTransactionParams(
        amount: event.amount,
        phoneNumber: event.phoneNumber,
      ),
    );
    
    await result.fold(
      (failure) async {
        emit(PaymentError(failure.message));
      },
      (initiation) async {
        // Create a transaction entity to save
        final transaction = Transaction(
          id: initiation.transactionId,
          amount: event.amount,
          currency: 'XAF',
          status: initiation.requiresChallenge 
              ? 'PENDING_VERIFICATION' 
              : (initiation.approved ? 'APPROVED' : 'BLOCKED'),
          createdAt: DateTime.now(),
          receiverName: event.receiverName ?? event.phoneNumber,
          receiverPhone: event.phoneNumber,
          riskScore: initiation.riskScore,
          riskLevel: initiation.riskLevel,
          decision: initiation.decision,
          recommendedAction: initiation.recommendedAction,
          explanation: initiation.explanation,
        );
        
        // Save to local storage
        await repository.saveTransaction(transaction);
        
        emit(PaymentSuccess(initiation));
        // Refresh the list after saving
        add(LoadTransactionsEvent());
      },
    );
  }

  Future<void> _onCreateEscrow(
    CreateEscrowEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentLoading());
    final result = await createEscrowUseCase(
      CreateEscrowParams(
        senderPhone: event.receiverPhone == '+99999991001' 
            ? '+99999991000' 
            : '+99999991001', 
        receiverPhone: event.receiverPhone,
        amount: event.amount,
      ),
    );
    result.fold(
      (failure) => emit(PaymentError(failure.message)),
      (escrow) => emit(EscrowSuccess(escrow)),
    );
  }

  Future<void> _onReleaseEscrow(
    ReleaseEscrowEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentLoading());
    final result = await releaseEscrowUseCase(event.escrowId);
    result.fold(
      (failure) => emit(PaymentError(failure.message)),
      (escrow) => emit(EscrowReleased(escrow)),
    );
  }

  Future<void> _onLoadTransactions(
    LoadTransactionsEvent event,
    Emitter<PaymentState> emit,
  ) async {
    final result = await repository.getTransactions();
    result.fold(
      (failure) => emit(PaymentError(failure.message)),
      (transactions) => emit(TransactionsLoaded(transactions)),
    );
  }

  Future<void> _onApproveTransaction(
    ApproveTransactionEvent event,
    Emitter<PaymentState> emit,
  ) async {
    final result = await repository.getTransactions();
    await result.fold(
      (failure) async {
        emit(PaymentError(failure.message));
      },
      (transactions) async {
        try {
          final tx = transactions.firstWhere((t) => t.id == event.transactionId);
          final updatedTx = Transaction(
            id: tx.id,
            amount: tx.amount,
            currency: tx.currency,
            status: 'APPROVED',
            createdAt: tx.createdAt,
            receiverName: tx.receiverName,
            receiverPhone: tx.receiverPhone,
            riskScore: tx.riskScore,
            riskLevel: tx.riskLevel,
            decision: tx.decision,
            recommendedAction: tx.recommendedAction,
            explanation: tx.explanation,
          );
          await repository.saveTransaction(updatedTx);
          add(LoadTransactionsEvent());
        } catch (e) {
          emit(PaymentError('Transaction not found'));
        }
      },
    );
  }
}
