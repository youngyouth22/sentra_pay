import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/local_storage/local_storage_service.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final LocalStorageService localStorageService;

  OnboardingBloc({required this.localStorageService}) : super(OnboardingInitial()) {
    on<CompleteOnboardingRequested>(_onCompleteOnboarding);
  }

  Future<void> _onCompleteOnboarding(
    CompleteOnboardingRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(OnboardingLoading());
    try {
      await localStorageService.setHasSeenOnboarding();
      emit(OnboardingSuccess());
    } catch (e) {
      emit(const OnboardingFailure('Failed to complete onboarding'));
    }
  }
}
