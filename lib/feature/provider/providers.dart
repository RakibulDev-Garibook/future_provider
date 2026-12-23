import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_provider_practice/core/api_client.dart';
import 'package:future_provider_practice/feature/model/user_model.dart';
import 'package:future_provider_practice/feature/repository/api_repository.dart';
import 'package:future_provider_practice/feature/state/control_state.dart';

/// Singleton HTTP client provider for DummyJSON API.
final dummyApiClientProvider = Provider<DummyApiClient>((ref) {
  return DummyApiClient();
});

/// Repository provider wrapping [DummyApiClient].
final dummyApiRepositoryProvider = Provider<DummyApiRepository>((ref) {
  return DummyApiRepository(ref.watch(dummyApiClientProvider));
});

/// Lesson 1 (Fundamentals), Lesson 2 (AsyncValue & .future),
/// Lesson 3 (Automatic retry), Lesson 4 (ref.refresh / ref.invalidate).
final usersListFutureProvider = FutureProvider<List<DummyUser>>(
  (ref) async {
    final repo = ref.watch(dummyApiRepositoryProvider);
    return repo.fetchUsers();
  },
  retry: (retryCount, error) {
    if (retryCount >= 2) return null;
    return const Duration(milliseconds: 800);
  },
);

/// Lesson 3 (Dependencies, Recomputation, Previous data during loading, Auto-retry):
/// Watches [lessonControlProvider.select((s) => s.selectedUserId)].
/// Kept alive (non-autoDispose) so selecting another user retains previous data
/// while recomputing the new user's details.
final selectedUserDetailsProvider = FutureProvider<DummyUser>(
  (ref) async {
    final userId = ref.watch(
      lessonControlProvider.select((s) => s.selectedUserId),
    );
    final repo = ref.watch(dummyApiRepositoryProvider);
    return repo.fetchUserById(userId);
  },
  retry: (retryCount, error) {
    if (retryCount >= 2) return null;
    return const Duration(milliseconds: 800);
  },
);
