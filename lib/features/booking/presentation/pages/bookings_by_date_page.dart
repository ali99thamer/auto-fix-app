import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart';
import 'package:car_fix_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../cubit/booking_cubit.dart';
import '../widgets/booking_card.dart';

class BookingsByDatePage extends StatefulWidget {
  const BookingsByDatePage({super.key});

  @override
  State<BookingsByDatePage> createState() => _BookingsByDatePageState();
}

class _BookingsByDatePageState extends State<BookingsByDatePage> {
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _fetchBookings();
  }

  void _fetchBookings() {
    final formattedDate = DateFormat('yyyy-MM-dd').format(_selectedDate);
    context.read<BookingCubit>().getBookingsByDate(formattedDate);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _fetchBookings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        return LoadingOverlay(
          isLoading: state.isLoading && state.bookingsByDate.isEmpty,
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
                l10n.calendarAction,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: () => _selectDate(context),
                  icon: const Icon(
                    Icons.calendar_month_outlined,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            body: Column(
              children: [
                _buildDateHeader(l10n),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async => _fetchBookings(),
                    child: _buildBody(state, l10n),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDateHeader(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: [
          Text(
            DateFormat('EEEE, d MMMM yyyy').format(_selectedDate),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          if (_isToday(_selectedDate))
            Text(
              l10n.todayLabel,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.blue,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBody(BookingState state, AppLocalizations l10n) {
    if (state.isLoading && state.bookingsByDate.isEmpty) {
      return const SizedBox.shrink();
    }

    if (state.failure != null && state.bookingsByDate.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(FailureMessage.mapFailureToMessage(state.failure!, l10n)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _fetchBookings,
              child: Text(l10n.retryButton),
            ),
          ],
        ),
      );
    }

    if (state.bookingsByDate.isEmpty) {
      return Center(child: Text(l10n.noBookingsAvailable));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: state.bookingsByDate.length,
      itemBuilder: (context, index) {
        return BookingCard(booking: state.bookingsByDate[index]);
      },
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
