import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/activity.dart';
import '../../../core/repositories/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/state_views.dart';

class ActivitiesScreen extends ConsumerStatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  ConsumerState<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends ConsumerState<ActivitiesScreen> {
  final _searchController = TextEditingController();
  ActivityCategory? _category;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activities = ref.watch(activitiesProvider);
    return Scaffold(
      body: AppBackground(
        child: AsyncValueView(
          value: activities,
          data: (items) {
            final filtered = items.where((activity) {
              final matchesQuery = _query.isEmpty ||
                  activity.title.toLowerCase().contains(_query.toLowerCase()) ||
                  activity.location.toLowerCase().contains(_query.toLowerCase());
              final matchesCategory = _category == null || activity.category == _category;
              return matchesQuery && matchesCategory;
            }).toList();

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Explore', style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Text(
                        'Find onboard experiences and save the ones you do not want to miss.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: const InputDecoration(
                          hintText: 'Search activities',
                          prefixIcon: Icon(Icons.search_rounded),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: const Text('All'),
                                selected: _category == null,
                                onSelected: (_) => setState(() => _category = null),
                              ),
                            ),
                            ...ActivityCategory.values.map(
                              (category) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(category.label),
                                  selected: _category == category,
                                  onSelected: (_) => setState(() => _category = category),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),
                if (filtered.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyState(
                      icon: Icons.search_off_rounded,
                      title: 'No experiences found',
                      message: 'Try another search or category.',
                    ),
                  )
                else
                  SliverList.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: ActivityCard(activity: filtered[index]),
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

class ActivityCard extends ConsumerWidget {
  const ActivityCard({required this.activity, super.key});

  final CruiseActivity activity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedActivitiesProvider).contains(activity.id);
    return GlassCard(
      onTap: () => context.go('/activities/${activity.id}'),
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 126,
            decoration: BoxDecoration(
              gradient: activityGradient(activity.imageSeed),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(AppTokens.radius24)),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 18,
                  top: 18,
                    child: Icon(iconForCategory(activity.category), size: 56, color: Colors.white.withOpacity(0.7)),
                ),
                Positioned(
                  left: 18,
                  bottom: 18,
                  child: Text(
                    activity.category.label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(activity.title, style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 6),
                      Text('${activity.timeLabel} - ${activity.location}'),
                      const SizedBox(height: 10),
                      Text(
                        activity.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: saved ? 'Remove favorite' : 'Save activity',
                  onPressed: () => ref.read(savedActivitiesProvider.notifier).toggle(activity.id),
                  icon: Icon(saved ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                  color: saved ? AppTokens.coral : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

LinearGradient activityGradient(String seed) {
  return switch (seed) {
    'reef' => const LinearGradient(colors: [Color(0xFF008C9E), Color(0xFF85D7CB)]),
    'stars' => const LinearGradient(colors: [Color(0xFF1E245C), Color(0xFF9275C7)]),
    'wave' => const LinearGradient(colors: [Color(0xFF005C97), Color(0xFF36D1DC)]),
    'stage' => const LinearGradient(colors: [Color(0xFF2D1B45), Color(0xFFD7B46A)]),
    _ => const LinearGradient(colors: [AppTokens.deepNavy, AppTokens.ocean]),
  };
}

IconData iconForCategory(ActivityCategory category) {
  return switch (category) {
    ActivityCategory.wellness => Icons.spa_rounded,
    ActivityCategory.adventure => Icons.surfing_rounded,
    ActivityCategory.entertainment => Icons.theater_comedy_rounded,
    ActivityCategory.family => Icons.family_restroom_rounded,
    ActivityCategory.enrichment => Icons.auto_stories_rounded,
  };
}
