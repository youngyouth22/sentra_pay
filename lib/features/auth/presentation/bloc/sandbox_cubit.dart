import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/sandbox_numbers.dart';

class SandboxCubit extends Cubit<SandboxNumber?> {
  SandboxCubit() : super(null);

  void selectScenario(SandboxNumber scenario) {
    emit(scenario);
  }

  void clearScenario() {
    emit(null);
  }
}
