import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Rider home screen: destination search entry point, primary "book a
/// ride" action, and a recent-rides list (empty state in Phase 1 since
/// ride history streaming from Firestore is wired up in a later phase).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimens.space16),
        children: [
          Text(
            l10n.homeGreeting('Rider'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppDimens.space24),
          SectionCard(
            title: l10n.homeWhereTo,
            child: Column(
              children: [
                AppTextField(
                  label: l10n.homeSearchDestination,
                  hintText: l10n.homeSearchDestination,
                  prefixIcon: Icons.search,
                ),
                const SizedBox(height: AppDimens.space16),
                PrimaryButton(
                  label: l10n.homeBookRide,
                  icon: Icons.local_taxi,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.homeBookRide)),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.space24),
          Text(
            l10n.homeRecentRides,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppDimens.space12),
          SectionCard(
            child: EmptyState(
              icon: Icons.history,
              message: l10n.homeNoRecentRides,
            ),
          ),
        ],
      ),
    );
  }
}
