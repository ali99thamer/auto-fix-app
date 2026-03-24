import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../cubit/booking_cubit.dart';

class VehicleFilterChips extends StatelessWidget {
  const VehicleFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        // Extract unique vehicles from myBookings to show in filter
        final vehicles = <Map<String, String>>[];
        vehicles.add({'name': l10n.allVehicles, 'vin': 'All'});

        final seenVins = <String>{};
        for (var booking in state.myBookings) {
          if (booking.vehicles != null) {
            for (var v in booking.vehicles!) {
              if (v.vin != null && !seenVins.contains(v.vin)) {
                seenVins.add(v.vin!);
                vehicles.add({
                  'name': '${v.brand ?? ""} ${v.model ?? ""}'.trim(),
                  'vin': v.vin!,
                });
              }
            }
          }
        }
        return SizedBox(
          height: 45,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: vehicles.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final vehicle = vehicles[index];
              final isSelected =
                  (state.selectedVehicleVin ?? 'All') == vehicle['vin'];

              return GestureDetector(
                onTap: () {
                  context.read<BookingCubit>().updateSelectedVehicleVin(
                    vehicle['vin'],
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blue : Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: isSelected ? Colors.blue : const Color(0xFFE2E8F0),
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Colors.blue.withValues(alpha: 0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      vehicle['name']!,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF64748B),
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
