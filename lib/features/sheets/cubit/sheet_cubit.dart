import 'package:flutter_bloc/flutter_bloc.dart';

class SheetState {
  final List<Map<String, String>> submittedSheets;

  SheetState({required this.submittedSheets});
}

class SheetCubit extends Cubit<SheetState> {
  SheetCubit()
    : super(
        SheetState(
          submittedSheets: [
            {
              'level': 'Level 2 TIS',
              'subject': 'FLUTTER',
              'chapter': 'chapter 3',
              'date': 'Next Week',
            },
            {
              'level': 'Level 3 TIS',
              'subject': 'PHP',
              'chapter': 'chapter 2',
              'date': 'Today',
            },
          ],
        ),
      );

  void addSheet(Map<String, String> sheet) {
    final updatedList = List<Map<String, String>>.from(state.submittedSheets)
      ..add(sheet);
    emit(SheetState(submittedSheets: updatedList));
  }

  void removeSheet(int index) {
    final updatedList = List<Map<String, String>>.from(state.submittedSheets)
      ..removeAt(index);
    emit(SheetState(submittedSheets: updatedList));
  }

  void clearSheets() {
    emit(SheetState(submittedSheets: []));
  }
}
