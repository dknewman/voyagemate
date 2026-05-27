import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/dining_venue.dart';
import '../../../core/repositories/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/state_views.dart';

class DiningScreen extends ConsumerWidget {
  const DiningScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final venues = ref.watch(diningVenuesProvider);
    return Scaffold(
      body: AppBackground(
        child: AsyncValueView(
          value: venues,
          data: (venues) => CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dining', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 6),
                    Text(
                      'Reserve refined restaurants and review attire before dinner.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              SliverList.builder(
                itemCount: venues.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _DiningCard(venue: venues[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DiningCard extends StatelessWidget {
  const _DiningCard({required this.venue});

  final DiningVenue venue;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () => context.go('/dining/${venue.id}'),
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 118,
            decoration: BoxDecoration(
              gradient: diningGradient(venue.accentSeed),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(AppTokens.radius24)),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 18,
                  top: 18,
                  child: Icon(Icons.restaurant_menu_rounded, size: 58, color: Colors.white.withOpacity(0.68)),
                ),
                Positioned(
                  left: 18,
                  bottom: 18,
                  child: Text(
                    venue.reservationStatus,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(venue.name, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text('${venue.cuisine} - ${venue.deck}'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(label: Text(venue.hours)),
                    Chip(label: Text(venue.dressCode)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

LinearGradient diningGradient(String seed) {
  return switch (seed) {
    'sun' => const LinearGradient(colors: [Color(0xFFD7B46A), Color(0xFFFFE0A3)]),
    'ember' => const LinearGradient(colors: [Color(0xFF3D1F24), Color(0xFFFF7A68)]),
    'garden' => const LinearGradient(colors: [Color(0xFF0B6B5B), Color(0xFFB8E1C9)]),
    _ => const LinearGradient(colors: [AppTokens.ocean, AppTokens.lagoon]),
  };
}
