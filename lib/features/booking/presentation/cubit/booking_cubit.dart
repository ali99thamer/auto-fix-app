import 'package:bloc/bloc.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../domain/usecases/assign_staff_usecase.dart';
import '../../domain/usecases/get_all_booking.dart';
import '../../domain/usecases/get_bookings_by_date.dart';
import '../../domain/usecases/get_dashboard_info.dart';
import '../../domain/usecases/get_my_bookings.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final GetAllBookingUseCase getAllBookingUseCase;
  final GetDashboardInfo getDashboardInfoUseCase;
  final AssignStaffUseCase assignStaffUseCase;
  final GetBookingsByDateUseCase getBookingsByDateUseCase;
  final GetMyBookingsUseCase getMyBookingsUseCase;

  BookingCubit({
    required this.getAllBookingUseCase,
    required this.getDashboardInfoUseCase,
    required this.assignStaffUseCase,
    required this.getBookingsByDateUseCase,
    required this.getMyBookingsUseCase,
  }) : super(BookingState());

  Future<void> getDashboardData() async {
    emit(state.copyWith(isLoading: true, clearFailure: true));
    final result = await getDashboardInfoUseCase();
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (data) => emit(state.copyWith(isLoading: false, dashboardData: data)),
    );
  }

  Future<void> getAllBookings({required int page, int limit = 10}) async {
    if (state.hasReachedMax && page != 1) return;

    if (page == 1) {
      emit(
        state.copyWith(
          isLoading: true,
          hasReachedMax: false,
          clearFailure: true,
        ),
      );
    } else {
      emit(state.copyWith(isLoading: true, clearFailure: true));
    }

    final result = await getAllBookingUseCase(page: page, limit: limit);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (newBookings) {
        if (newBookings.isEmpty) {
          emit(
            state.copyWith(
              isLoading: false,
              allBookings: page == 1 ? [] : state.allBookings,
              hasReachedMax: true,
            ),
          );
        } else {
          emit(
            state.copyWith(
              isLoading: false,
              allBookings: page == 1
                  ? newBookings
                  : state.allBookings + newBookings,
              hasReachedMax: newBookings.length < limit,
            ),
          );
        }
      },
    );
  }

  Future<void> getBookingsByDate(String date) async {
    emit(
      state.copyWith(isLoading: true, bookingsByDate: [], clearFailure: true),
    );
    final result = await getBookingsByDateUseCase(date);
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (bookings) =>
          emit(state.copyWith(isLoading: false, bookingsByDate: bookings)),
    );
  }

  Future<void> assignStaff({
    required int bookingId,
    required String engineerEmail,
    required List<String> technicianEmails,
    required String scheduleTime,
  }) async {
    emit(
      state.copyWith(
        isAssigning: true,
        clearFailure: true,
        clearSuccessMessage: true,
      ),
    );

    final result = await assignStaffUseCase(
      bookingId: bookingId,
      engineerEmail: engineerEmail,
      technicianEmails: technicianEmails,
      scheduleTime: scheduleTime,
    );

    result.fold(
      (failure) => emit(state.copyWith(isAssigning: false, failure: failure)),
      (message) =>
          emit(state.copyWith(isAssigning: false, successMessage: message)),
    );
  }

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void updateStatusFilter(String status) {
    emit(state.copyWith(selectedStatus: status));
  }

  void clearStatus() {
    emit(state.copyWith(clearFailure: true, clearSuccessMessage: true));
  }

  void initAssignment() {
    emit(
      state.copyWith(
        selectedTechnicians: [],
        clearEngineer: true,
        clearScheduleTime: true,
        availableTechnicians: [],
        staffRoleFilter: 'All',
        technicianSearchQuery: '',
      ),
    );
  }

  void setAvailableTechnicians(List<User> staff) {
    final currentStaff = List<User>.from(state.availableTechnicians);
    for (var user in staff) {
      if (!currentStaff.any((u) => u.email == user.email)) {
        currentStaff.add(user);
      }
    }
    emit(state.copyWith(availableTechnicians: currentStaff));
  }

  void toggleTechnicianSelection(User technician) {
    final currentSelected = List<User>.from(state.selectedTechnicians);
    if (currentSelected.any((u) => u.email == technician.email)) {
      currentSelected.removeWhere((u) => u.email == technician.email);
    } else {
      currentSelected.add(technician);
    }
    emit(state.copyWith(selectedTechnicians: currentSelected));
  }

  void toggleEngineerSelection(User engineer) {
    if (state.selectedEngineer?.email == engineer.email) {
      emit(state.copyWith(clearEngineer: true));
    } else {
      emit(state.copyWith(selectedEngineer: engineer));
    }
  }

  void selectScheduleTime(DateTime time) {
    emit(state.copyWith(selectedScheduleTime: time));
  }

  void updateTechnicianSearchQuery(String query) {
    emit(state.copyWith(technicianSearchQuery: query));
  }

  void updateStaffRoleFilter(String role) {
    emit(state.copyWith(staffRoleFilter: role));
  }

  Future<void> getMyBookings() async {
    emit(state.copyWith(isLoading: true, clearFailure: true));
    final result = await getMyBookingsUseCase();
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (bookings) =>
          emit(state.copyWith(isLoading: false, myBookings: bookings)),
    );
  }

  void updateSelectedVehicleVin(String? vin) {
    emit(state.copyWith(selectedVehicleVin: vin));
  }
}
