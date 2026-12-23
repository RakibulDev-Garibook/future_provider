import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_provider_practice/core/api_client.dart';
import 'package:future_provider_practice/feature/model/user_model.dart';
import 'package:future_provider_practice/feature/repository/api_repository.dart';
import 'package:future_provider_practice/feature/state/control_state.dart';

final HomeProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final ApiRepositoryProvider = Provider<ApiRepository>((ref) {
  return ApiRepository(ref.watch(HomeProvider));
});

final usersListFutureProvider = FutureProvider<List<DummyUser>>(
  (ref) async {
    final repo = ref.watch(ApiRepositoryProvider);
    return repo.fetchUsers();
  },
  retry: (retryCount, error) {
    if (retryCount >= 2) return null;
    return const Duration(milliseconds: 800);
  },
);

final selectedUserDetailsProvider = FutureProvider<DummyUser>(
  (ref) async {
    final userId = ref.watch(
      lessonControlProvider.select((s) => s.selectedUserId),
    );
    final repo = ref.watch(ApiRepositoryProvider);
    return repo.fetchUserById(userId);
  },
  retry: (retryCount, error) {
    if (retryCount >= 2) return null;
    return const Duration(milliseconds: 800);
  },
);
