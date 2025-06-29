import 'package:flutter_bloc/flutter_bloc.dart';

class ResetCodeState {
  final List<String> codeDigits;

  ResetCodeState({required this.codeDigits});

  ResetCodeState copyWith({List<String>? codeDigits}) {
    return ResetCodeState(codeDigits: codeDigits ?? this.codeDigits);
  }
}

class ResetCodeCubit extends Cubit<ResetCodeState> {
  ResetCodeCubit() : super(ResetCodeState(codeDigits: List.filled(5, '')));

  void updateDigit(int index, String value) {
    final updatedDigits = List<String>.from(state.codeDigits);
    updatedDigits[index] = value;
    emit(state.copyWith(codeDigits: updatedDigits));
  }

  void submitCode() {
    final code = state.codeDigits.join();
    // You can validate or send the code here
    print("Entered Code: $code");
  }
}
