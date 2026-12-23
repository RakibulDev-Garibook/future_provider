import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/providers.dart';
import '../state/control_state.dart';

class UserDetailsView extends ConsumerWidget {
  const UserDetailsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedUserId = ref.watch(
      lessonControlProvider.select((s) => s.selectedUserId),
    );
    final userAsync = ref.watch(selectedUserDetailsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          userAsync.hasValue
              ? userAsync.requireValue.fullName
              : 'User #$selectedUserId',
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(selectedUserDetailsProvider.future),
        child: userAsync.when(
          // Lesson 3: Keeps previous user data visible while loading a newly selected user.
          skipLoadingOnReload: true,
          skipLoadingOnRefresh: true,
          data: (user) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (userAsync.isLoading)
                const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: LinearProgressIndicator(),
                ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: user.image.isNotEmpty
                                ? NetworkImage(user.image)
                                : null,
                            child: user.image.isEmpty
                                ? Text('${user.id}')
                                : null,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.fullName,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                Text('@${user.username} • ${user.role}'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      _DetailRow(label: 'User ID', value: '${user.id}'),
                      _DetailRow(label: 'Email', value: user.email),
                      _DetailRow(label: 'Phone', value: user.phone),
                      _DetailRow(
                        label: 'Age / Gender',
                        value: '${user.age} / ${user.gender}',
                      ),
                      _DetailRow(
                        label: 'Company',
                        value: '${user.companyTitle} at ${user.companyName}',
                      ),
                      _DetailRow(
                        label: 'Location',
                        value: '${user.city}, ${user.country}',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SizedBox(height: 80),
              Icon(
                Icons.cloud_off,
                size: 48,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(
                'Failed to load user #$selectedUserId: $err',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Center(
                child: FilledButton.icon(
                  // Lesson 4: ref.invalidate() marks the provider dirty so it re-fetches.
                  onPressed: () => ref.invalidate(selectedUserDetailsProvider),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
