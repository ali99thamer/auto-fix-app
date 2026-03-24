import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart';
import 'package:car_fix_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/booking_entity.dart';
import '../cubit/booking_cubit.dart';
import '../widgets/history_booking_card.dart';
import '../widgets/vehicle_filter_chips.dart';

class MyBookingsHistoryPage extends StatelessWidget {
  const MyBookingsHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Trigger fetch when page is built for the first time
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingCubit>().getMyBookings();
    });

    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        return LoadingOverlay(
          isLoading: state.isLoading && state.myBookings.isEmpty,
          child: Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Color(0xFF0F172A),
                  size: 20,
                ),
              ),
              title: Text(
                l10n.serviceHistoryTitle,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
            ),
            body: Column(
              children: [
                const SizedBox(height: 16),
                const VehicleFilterChips(),
                const SizedBox(height: 8),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async =>
                        context.read<BookingCubit>().getMyBookings(),
                    child: _buildBody(context, state, l10n),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    BookingState state,
    AppLocalizations l10n,
  ) {
    if (state.isLoading && state.myBookings.isEmpty) {
      return const SizedBox.shrink();
    }

    if (state.failure != null && state.myBookings.isEmpty) {
      return ListView(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    FailureMessage.mapFailureToMessage(state.failure!, l10n),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<BookingCubit>().getMyBookings(),
                    child: Text(l10n.retryButton),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    final bookings = state.filteredMyBookings;

    if (bookings.isEmpty) {
      return ListView(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: Center(child: Text(l10n.noBookingsAvailable)),
          ),
        ],
      );
    }

    final groupedBookings = _groupBookingsByMonth(bookings);
    final sortedMonths = groupedBookings.keys.toList()
      ..sort((a, b) {
        // Sort by date (descending)
        final dateA = DateFormat('MMMM yyyy').parse(a);
        final dateB = DateFormat('MMMM yyyy').parse(b);
        return dateB.compareTo(dateA);
      });

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      itemCount: sortedMonths.length + 1,
      itemBuilder: (context, index) {
        if (index == sortedMonths.length) {
          return const _NoMoreHistoryFooter();
        }

        final monthKey = sortedMonths[index];
        final monthBookings = groupedBookings[monthKey]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                monthKey.toUpperCase(),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF94A3B8),
                  letterSpacing: 1.2,
                ),
              ),
            ),
            ...monthBookings.map(
              (booking) => HistoryBookingCard(booking: booking),
            ),
          ],
        );
      },
    );
  }

  Map<String, List<Booking>> _groupBookingsByMonth(List<Booking> bookings) {
    final Map<String, List<Booking>> grouped = {};
    for (var booking in bookings) {
      if (booking.createdAt != null) {
        final monthName = DateFormat('MMMM yyyy').format(booking.createdAt!);
        if (!grouped.containsKey(monthName)) {
          grouped[monthName] = [];
        }
        grouped[monthName]!.add(booking);
      }
    }
    return grouped;
  }
}

class _NoMoreHistoryFooter extends StatelessWidget {
  const _NoMoreHistoryFooter();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.history,
              color: Color(0xFF94A3B8),
              size: 24,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.noMoreHistoryToShow,
            style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
          ),
        ],
      ),
    );
  }
}
