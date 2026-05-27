import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/repositories/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/state_views.dart';
import 'dining_screen.dart';

class DiningDetailScreen extends ConsumerWidget {
  const DiningDetailScreen({required this.venueId, super.key});

  final String venueId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final venue = ref.watch(diningVenueProvider(venueId));
    return Scaffold(
      body: AppBackground(
        padding: EdgeInsets.zero,
        child: AsyncValueView(
          value: venue,
          data: (venue) {
            if (venue == null) {
              return const EmptyState(
                icon: Icons.no_food_rounded,
                title: 'Venue unavailable',
                message: 'This restaurant could not be found.',
              );
            }

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 260,
                  pinned: true,
                  backgroundColor: AppTokens.deepNavy,
                  foregroundColor: Colors.white,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(venue.name),
                    background: Container(
                      decoration: BoxDecoration(gradient: diningGradient(venue.accentSeed)),
                      child: Icon(
                        Icons.local_dining_rounded,
                        color: Colors.white.withOpacity(0.28),
                        size: 144,
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(20),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      Text(venue.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5)),
                      const SizedBox(height: 18),
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Reservation', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 14),
                            _DiningDetailRow(icon: Icons.event_available_rounded, label: 'Status', value: venue.reservationStatus),
                            _DiningDetailRow(icon: Icons.schedule_rounded, label: 'Hours', value: venue.hours),
                            _DiningDetailRow(icon: Icons.checkroom_rounded, label: 'Dress code', value: venue.dressCode),
                            _DiningDetailRow(icon: Icons.deck_rounded, label: 'Location', value: venue.deck),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Signature items', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 12),
                            ...venue.signatureItems.map(
                              (item) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(Icons.star_rounded, color: AppTokens.champagne),
                                title: Text(item),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      PrimaryButton(
                        label: 'Request Reservation',
                        icon: Icons.event_seat_rounded,
                        onPressed: () {},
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

class _DiningDetailRow extends StatelessWidget {
  const _DiningDetailRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTokens.ocean),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
        ],
      ),
    );
  }
}
