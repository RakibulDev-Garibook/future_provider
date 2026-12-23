import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds interactive selection state for the user details page.
class LessonControlState {
  const LessonControlState({
    this.selectedUserId = 1,
  });

  final int selectedUserId;

  LessonControlState copyWith({
    int? selectedUserId,
  }) {
    return LessonControlState(
      selectedUserId: selectedUserId ?? this.selectedUserId,
    );
  }
}

class LessonControlNotifier extends Notifier<LessonControlState> {
  @override
  LessonControlState build() => const LessonControlState();

  void selectUser(int userId) {
    state = state.copyWith(selectedUserId: userId);
  }
}

final lessonControlProvider =
    NotifierProvider<LessonControlNotifier, LessonControlState>(
  LessonControlNotifier.new,
);
