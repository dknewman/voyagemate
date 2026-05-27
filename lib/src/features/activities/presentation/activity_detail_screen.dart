import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/activity.dart';
import '../../../core/repositories/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/state_views.dart';
import 'activities_screen.dart';

class ActivityDetailScreen extends ConsumerWidget {
  const ActivityDetailScreen({required this.activityId, super.key});

  final String activityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activity = ref.watch(activityProvider(activityId));
    final saved = ref.watch(savedActivitiesProvider).contains(activityId);

    return Scaffold(
      body: AppBackground(
        padding: EdgeInsets.zero,
        child: AsyncValueView(
          value: activity,
          data: (activity) {
            if (activity == null) {
              return const EmptyState(
                icon: Icons.explore_off_rounded,
                title: 'Activity unavailable',
                message: 'This experience is no longer available.',
              );
            }

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 280,
                  pinned: true,
                  backgroundColor: AppTokens.deepNavy,
                  foregroundColor: Colors.white,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(activity.title),
                    background: Container(
                      decoration: BoxDecoration(gradient: activityGradient(activity.imageSeed)),
                      child: Icon(
                        Icons.explore_rounded,
                        color: Colors.white.withOpacity(0.28),
                        size: 144,
                      ),
                    ),
                  ),
                  actions: [
                    IconButton(
                      tooltip: saved ? 'Remove favorite' : 'Save activity',
                      onPressed: () => ref.read(savedActivitiesProvider.notifier).toggle(activity.id),
                      icon: Icon(saved ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                    ),
                  ],
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(20),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(label: Text(activity.category.label)),
                          Chip(label: Text(activity.duration)),
                          Chip(label: Text(activity.capacityLabel)),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(activity.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5)),
                      const SizedBox(height: 22),
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Details', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 16),
                            _DetailRow(icon: Icons.schedule_rounded, label: 'Time', value: activity.timeLabel),
                            _DetailRow(icon: Icons.place_rounded, label: 'Location', value: activity.location),
                            _DetailRow(icon: Icons.confirmation_number_rounded, label: 'Capacity', value: activity.capacityLabel),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Highlights', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 12),
                            ...activity.highlights.map(
                              (item) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 6),
                                child: Row(
                                  children: [
                                    const Icon(Icons.check_circle_rounded, color: AppTokens.lagoon, size: 20),
                                    const SizedBox(width: 10),
                                    Expanded(child: Text(item)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      PrimaryButton(
                        label: saved ? 'Saved to Favorites' : 'Save Activity',
                        icon: saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        onPressed: () => ref.read(savedActivitiesProvider.notifier).toggle(activity.id),
                      ),
                    ]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: AppTokens.ocean),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          Text(value, style: Theme.of(context).textTheme.labelLarge),
        ],
      ),
    );
  }
}
