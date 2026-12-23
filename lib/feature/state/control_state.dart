import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeControlState {
  const HomeControlState({
    this.selectedUserId = 1,
  });

  final int selectedUserId;

  HomeControlState copyWith({
    int? selectedUserId,
  }) {
    return HomeControlState(
      selectedUserId: selectedUserId ?? this.selectedUserId,
    );
  }
}

class LessonControlNotifier extends Notifier<HomeControlState> {
  @override
  HomeControlState build() => const HomeControlState();

  void selectUser(int userId) {
    state = state.copyWith(selectedUserId: userId);
  }
}

final lessonControlProvider =
    NotifierProvider<LessonControlNotifier, HomeControlState>(
  LessonControlNotifier.new,
);
