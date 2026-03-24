import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart';
import 'package:car_fix_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/booking_entity.dart';
import '../cubit/booking_cubit.dart';
import '../widgets/booking_card.dart';
import '../widgets/booking_status_filter.dart';

class AllBookingsPage extends StatelessWidget {
  const AllBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        return LoadingOverlay(
          isLoading: state.isLoading && state.allBookings.isEmpty,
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
                l10n.allBookingsPageTitle,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),
            body: Column(
              children: [
                _buildHeaderSection(context, l10n),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      if (state.isLoading && state.allBookings.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      if (state.failure != null && state.allBookings.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                child: Text(
                                  FailureMessage.mapFailureToMessage(
                                    state.failure!,
                                    l10n,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 8,
                                  ),
                                  minimumSize: const Size(100, 36),
                                ),
                                onPressed: () => context
                                    .read<BookingCubit>()
                                    .getAllBookings(page: 1, limit: 10),
                                child: Text(l10n.retryButton),
                              ),
                            ],
                          ),
                        );
                      }

                      final bookings = state.filteredBookings;

                      return RefreshIndicator(
                        onRefresh: () async {
                          await context.read<BookingCubit>().getAllBookings(
                            page: 1,
                            limit: 10,
                          );
                        },
                        child: NotificationListener<ScrollNotification>(
                          onNotification: (ScrollNotification scrollInfo) {
                            if (scrollInfo.metrics.pixels >=
                                    scrollInfo.metrics.maxScrollExtent * 0.8 &&
                                !state.isLoading &&
                                !state.hasReachedMax) {
                              final nextPage =
                                  (state.allBookings.length / 10).floor() + 1;
                              context.read<BookingCubit>().getAllBookings(
                                page: nextPage,
                                limit: 10,
                              );
                            }
                            return false;
                          },
                          child: bookings.isEmpty && !state.isLoading
                              ? ListView(
                                  children: [
                                    SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.6,
                                      child: Center(
                                        child: Text(
                                          l10n.noBookingsMatchingFilters,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : _BookingListView(
                                  bookings: bookings,
                                  l10n: l10n,
                                  isLoadingMore:
                                      state.isLoading &&
                                      state.allBookings.isNotEmpty,
                                ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color(0xFF3B82F6),
              child: const Icon(Icons.add, color: Colors.white, size: 30),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderSection(BuildContext context, AppLocalizations l10n) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              onChanged: (value) =>
                  context.read<BookingCubit>().updateSearchQuery(value),
              decoration: InputDecoration(
                hintText: l10n.allBookingsSearchHint,
                hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF94A3B8)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 16),
          BlocBuilder<BookingCubit, BookingState>(
            buildWhen: (previous, current) =>
                previous.selectedStatus != current.selectedStatus,
            builder: (context, state) {
              return BookingStatusFilter(
                selectedStatus: state.selectedStatus,
                onStatusChanged: (status) {
                  context.read<BookingCubit>().updateStatusFilter(status);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BookingListView extends StatelessWidget {
  final List<Booking> bookings;
  final AppLocalizations l10n;
  final bool isLoadingMore;

  const _BookingListView({
    required this.bookings,
    required this.l10n,
    required this.isLoadingMore,
  });

  @override
  Widget build(BuildContext context) {
    final groupedMap = _groupBookingsByDate(bookings);
    final sortedDates = groupedMap.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: sortedDates.length + (isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == sortedDates.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final date = sortedDates[index];
        final dayBookings = groupedMap[date];

        if (dayBookings == null) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DateHeader(date: date, count: dayBookings.length, l10n: l10n),
            ...dayBookings.map((b) => BookingCard(booking: b)),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Map<DateTime, List<Booking>> _groupBookingsByDate(List<Booking> bookings) {
    final Map<DateTime, List<Booking>> grouped = {};
    for (var booking in bookings) {
      if (booking.createdAt != null) {
        final date = DateTime(
          booking.createdAt!.year,
          booking.createdAt!.month,
          booking.createdAt!.day,
        );
        grouped.putIfAbsent(date, () => []).add(booking);
      }
    }
    return grouped;
  }
}

class _DateHeader extends StatelessWidget {
  final DateTime date;
  final int count;
  final AppLocalizations l10n;

  const _DateHeader({
    required this.date,
    required this.count,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _formatHeaderDate(date, l10n),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFF64748B),
              letterSpacing: 1.1,
            ),
          ),
          Text(
            l10n.bookingsCount(count),
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF94A3B8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _formatHeaderDate(DateTime date, AppLocalizations l10n) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (date == today) return l10n.todayLabel;
    if (date == yesterday) return l10n.yesterdayLabel;

    return "${date.day} / ${date.month} / ${date.year}";
  }
}
