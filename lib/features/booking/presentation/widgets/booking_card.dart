import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/booking_entity.dart';
import '../pages/assign_staff_page.dart';

class BookingCard extends StatelessWidget {
  final Booking booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final vehicle = booking.vehicles?.isNotEmpty == true
        ? booking.vehicles![0]
        : null;
    final service = booking.services?.isNotEmpty == true
        ? booking.services![0]
        : null;
    final statusColor = _getStatusColor(booking.status);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AssignStaffPage(booking: booking),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: IntrinsicHeight(
            child: Row(
              children: [
                // Status Side Bar
                Container(
                  width: 4,
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            // Vehicle Icon Background
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1F5F9),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _getVehicleIcon(vehicle?.brand),
                                color: const Color(0xFF64748B),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Vehicle & Customer Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    vehicle != null
                                        ? "${vehicle.brand} ${vehicle.model} ${vehicle.year}"
                                        : "Unknown Vehicle",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Color(0xFF0F172A),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    booking.customer != null
                                        ? "${booking.customer!.firstName ?? ''} ${booking.customer!.lastName ?? ''}"
                                        : "Unknown Customer",
                                    style: const TextStyle(
                                      color: Color(0xFF3B82F6),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Status Badge
                            _StatusBadge(
                              status: booking.status ?? 'PENDING',
                              color: statusColor,
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Service & Time
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _DetailItem(
                              label: "Service",
                              value: service?.name ?? "N/A",
                            ),
                            _DetailItem(
                              label: "Time",
                              value: booking.createdAt != null
                                  ? DateFormat(
                                      'hh:mm a',
                                    ).format(booking.createdAt!)
                                  : "N/A",
                              crossAxisAlignment: CrossAxisAlignment.end,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Divider(height: 1, color: Color(0xFFF1F5F9)),
                        const SizedBox(height: 12),
                        // Assignment Info (Engineer & Technicians)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _DetailItem(
                                label: "Engineer",
                                value: booking.engineer != null
                                    ? "${booking.engineer!.firstName ?? ''} ${booking.engineer!.lastName ?? ''}"
                                    : "Not Assigned",
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _DetailItem(
                                label: "Technicians",
                                value:
                                    (booking.technicians != null &&
                                        booking.technicians!.isNotEmpty)
                                    ? booking.technicians!
                                          .map((t) => t.firstName ?? '')
                                          .where((name) => name.isNotEmpty)
                                          .join(", ")
                                    : "None",
                                crossAxisAlignment: CrossAxisAlignment.end,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toUpperCase()) {
      case 'PENDING':
        return const Color(0xFFF59E0B);
      case 'IN_PROGRESS':
        return const Color(0xFF3B82F6);
      case 'CONFIRMED':
        return const Color(0xFF06B6D4);
      case 'COMPLETED':
        return const Color(0xFF10B981);
      case 'CANCELLED':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF94A3B8);
    }
  }

  IconData _getVehicleIcon(String? brand) {
    if (brand?.toLowerCase().contains('yamaha') == true) {
      return Icons.motorcycle;
    }
    return Icons.directions_car_filled_outlined;
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color color;

  const _StatusBadge({required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.replaceAll('_', ' '),
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final String label;
  final String value;
  final CrossAxisAlignment crossAxisAlignment;

  const _DetailItem({
    required this.label,
    required this.value,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF0F172A),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: crossAxisAlignment == CrossAxisAlignment.end
              ? TextAlign.right
              : TextAlign.left,
        ),
      ],
    );
  }
}
