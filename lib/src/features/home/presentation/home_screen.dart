import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/repositories/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_panel.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final voyage = ref.watch(voyageProvider);
    final weather = ref.watch(weatherProvider).value;
    final itinerary = ref.watch(itineraryProvider).value ?? const [];
    final guest = ref.watch(guestProfileProvider).value;

    return Scaffold(
      body: AppBackground(
        child: AsyncValueView(
          value: voyage,
          data: (voyage) => CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, ${guest?.name.split(' ').first ?? 'Avery'}',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your suite, schedule, and voyage details are ready.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 20),
                    GradientPanel(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.directions_boat_filled_rounded, color: Colors.white),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  voyage.shipName,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            voyage.routeName,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${voyage.nights} nights - Sailing from ${voyage.currentPort}',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                          ),
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              _MetricTile(label: 'Sails in', value: '${voyage.daysUntilSailing}d'),
                              const SizedBox(width: 12),
                              _MetricTile(label: 'Stateroom', value: guest?.stateroom.split(' - ').last ?? '1062'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: GlassCard(
                            child: _QuickCard(
                              icon: Icons.wb_sunny_rounded,
                              title: weather == null ? '--F' : '${weather.temperature}F',
                              subtitle: weather?.condition ?? 'Loading',
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GlassCard(
                            child: _QuickCard(
                              icon: Icons.air_rounded,
                              title: weather?.wind ?? '--',
                              subtitle: weather?.seaState ?? 'Sea state',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    SectionHeader(
                      title: 'Today at a glance',
                      actionLabel: 'View all',
                      onAction: () => context.go('/itinerary'),
                    ),
                  ],
                ),
              ),
              SliverList.builder(
                itemCount: itinerary.isEmpty ? 0 : itinerary.first.events.length,
                itemBuilder: (context, index) {
                  final event = itinerary.first.events[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GlassCard(
                      padding: const EdgeInsets.all(16),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: AppTokens.champagne.withOpacity(0.2),
                          child: const Icon(Icons.schedule_rounded, color: AppTokens.deepNavy),
                        ),
                        title: Text(event.title),
                        subtitle: Text('${event.time} - ${event.location}'),
                      ),
                    ),
                  );
                },
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _ActionButton(icon: Icons.explore_rounded, label: 'Activities', onTap: () => context.go('/activities')),
                      _ActionButton(icon: Icons.restaurant_rounded, label: 'Dining', onTap: () => context.go('/dining')),
                      _ActionButton(icon: Icons.person_rounded, label: 'Guest', onTap: () => context.go('/profile')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.14),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
            const SizedBox(height: 4),
            Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppTokens.champagne),
        const SizedBox(height: 12),
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onTap,
    );
  }
}
