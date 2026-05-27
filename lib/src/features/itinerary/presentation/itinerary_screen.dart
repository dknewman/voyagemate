import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/activity.dart';
import '../../../core/models/itinerary.dart';
import '../../../core/repositories/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/state_views.dart';

class ItineraryScreen extends ConsumerStatefulWidget {
  const ItineraryScreen({super.key});

  @override
  ConsumerState<ItineraryScreen> createState() => _ItineraryScreenState();
}

class _ItineraryScreenState extends ConsumerState<ItineraryScreen> {
  int _selectedDay = 0;
  ActivityCategory? _category;

  @override
  Widget build(BuildContext context) {
    final itinerary = ref.watch(itineraryProvider);
    return Scaffold(
      body: AppBackground(
        child: AsyncValueView(
          value: itinerary,
          data: (days) {
            final selectedDay = days[_selectedDay.clamp(0, days.length - 1)];
            final events = selectedDay.events
                .where((event) => _category == null || event.category == _category)
                .toList();
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Itinerary', style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Text(
                        'Plan each day by port, time, and experience type.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        height: 104,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: days.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final day = days[index];
                            return _DayPill(
                              day: day,
                              selected: index == _selectedDay,
                              onTap: () => setState(() => _selectedDay = index),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('All'),
                            selected: _category == null,
                            onSelected: (_) => setState(() => _category = null),
                          ),
                          ...ActivityCategory.values.map(
                            (category) => ChoiceChip(
                              label: Text(category.label),
                              selected: _category == category,
                              onSelected: (_) => setState(() => _category = category),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(selectedDay.summary, style: Theme.of(context).textTheme.bodyLarge),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                if (events.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyState(
                      icon: Icons.filter_alt_off_rounded,
                      title: 'No plans match this filter',
                      message: 'Try another category for this sailing day.',
                    ),
                  )
                else
                  SliverList.builder(
                    itemCount: events.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _EventCard(event: events[index]),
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

class _DayPill extends StatelessWidget {
  const _DayPill({required this.day, required this.selected, required this.onTap});

  final ItineraryDay day;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 154,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? AppTokens.deepNavy : Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(AppTokens.radius24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Day ${day.dayNumber}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: selected ? AppTokens.champagne : null,
                  ),
            ),
            const Spacer(),
            Text(
              day.portName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: selected ? Colors.white : null,
                  ),
            ),
            Text(
              day.dateLabel,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: selected ? Colors.white70 : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event});

  final ItineraryEvent event;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppTokens.ocean.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.anchor_rounded, color: AppTokens.ocean),
              ),
              Container(width: 2, height: 44, color: AppTokens.ocean.withOpacity(0.18)),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.time, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTokens.champagne)),
                const SizedBox(height: 4),
                Text(event.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(event.location, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(
                  event.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
