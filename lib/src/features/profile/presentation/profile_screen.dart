import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/repositories/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_panel.dart';
import '../../../core/widgets/state_views.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guest = ref.watch(guestProfileProvider);
    final voyage = ref.watch(voyageProvider).value;
    final savedCount = ref.watch(savedActivitiesProvider).length;

    return Scaffold(
      body: AppBackground(
        child: AsyncValueView(
          value: guest,
          data: (guest) => ListView(
            children: [
              Text('Guest', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Booking, travel party, and account preferences.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 20),
              GradientPanel(
                colors: const [AppTokens.deepNavy, Color(0xFF143A5A)],
                child: Row(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.14),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Icon(Icons.person_rounded, color: Colors.white, size: 42),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(guest.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
                          const SizedBox(height: 4),
                          Text(guest.memberTier, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTokens.champagne)),
                          const SizedBox(height: 4),
                          Text(guest.stateroom, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Booking summary', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 14),
                    _ProfileRow(icon: Icons.confirmation_number_rounded, label: 'Booking', value: guest.bookingNumber),
                    _ProfileRow(icon: Icons.directions_boat_rounded, label: 'Voyage', value: voyage?.routeName ?? 'Loading'),
                    _ProfileRow(icon: Icons.favorite_rounded, label: 'Saved activities', value: '$savedCount'),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text('Travel party', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              ...guest.travelParty.map(
                (person) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppTokens.ocean.withOpacity(0.12),
                          child: Text(person.name.substring(0, 1)),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(person.name, style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text('${person.role} - ${person.preferences.join(', ')}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: const [
                    _SettingsTile(icon: Icons.notifications_rounded, title: 'Notifications'),
                    Divider(height: 1),
                    _SettingsTile(icon: Icons.dark_mode_rounded, title: 'Appearance'),
                    Divider(height: 1),
                    _SettingsTile(icon: Icons.help_rounded, title: 'Guest services'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.icon, required this.label, required this.value});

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

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTokens.ocean),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {},
    );
  }
}
