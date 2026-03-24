import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class BrowseServicesGrid extends StatelessWidget {
  const BrowseServicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final services = [
      {
        'title': l10n.oilAndFluids,
        'subtitle': l10n.checkingLevels,
        'image': 'assets/car_workshop_bg.png', // Using existing asset as placeholder
      },
      {
        'title': l10n.brakesAndSuspension,
        'subtitle': l10n.safetyFirst,
        'image': 'assets/car_workshop_bg.png',
      },
      {
        'title': l10n.mechanical,
        'subtitle': l10n.engineRepair,
        'image': 'assets/car_workshop_bg.png',
      },
      {
        'title': l10n.tiresAndWheels,
        'subtitle': l10n.replacement,
        'image': 'assets/car_workshop_bg.png',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.4,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: AssetImage(service['image'] as String),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.4),
                BlendMode.darken,
              ),
            ),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                service['title'] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                service['subtitle'] as String,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
