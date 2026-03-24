part of 'booking_cubit.dart';

class BookingState extends Equatable {
  final bool isLoading;
  final bool isAssigning;
  final bool isCancelling;
  final String? successMessage;
  final DashboardEntity? dashboardData;
  final List<Booking> allBookings;
  final List<Booking> bookingsByDate;
  final List<Booking> myBookings;
  final bool hasReachedMax;
  final String searchQuery;
  final String selectedStatus;
  final Failure? failure;

  // Fields for Assignment Page
  final List<User> availableTechnicians;
  final List<User> selectedTechnicians;
  final List<User> availableEngineers;
  final User? selectedEngineer;
  final DateTime? selectedScheduleTime;
  final String technicianSearchQuery;
  final String staffRoleFilter; // "All", "Technician", "Engineer"

  // Field for Bookings By Date Page
  final DateTime searchDate;

  // Field for My Bookings Page
  final String? selectedVehicleVin;

  BookingState({
    this.isLoading = false,
    this.isAssigning = false,
    this.isCancelling = false,
    this.successMessage,
    this.dashboardData,
    this.allBookings = const [],
    this.bookingsByDate = const [],
    this.myBookings = const [],
    this.hasReachedMax = false,
    this.searchQuery = '',
    this.selectedStatus = 'All',
    this.failure,
    this.availableTechnicians = const [],
    this.selectedTechnicians = const [],
    this.availableEngineers = const [],
    this.selectedEngineer,
    this.selectedScheduleTime,
    this.technicianSearchQuery = '',
    this.staffRoleFilter = 'All',
    DateTime? searchDate,
    this.selectedVehicleVin,
  }) : searchDate = searchDate ?? DateTime.now();

  List<User> get filteredStaff {
    var staff = availableTechnicians;

    if (staffRoleFilter == 'Technician') {
      staff = staff.where((u) => u.role?.value == 'TECHNICIAN').toList();
    } else if (staffRoleFilter == 'Engineer') {
      staff = staff.where((u) => u.role?.value == 'ENGINEER').toList();
    }

    if (technicianSearchQuery.isNotEmpty) {
      final query = technicianSearchQuery.toLowerCase();
      staff = staff.where((t) {
        return (t.firstName?.toLowerCase().contains(query) ?? false) ||
            (t.lastName?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    return staff;
  }

  List<Booking> get filteredBookings {
    var filtered = allBookings;

    if (selectedStatus != 'All') {
      filtered = filtered
          .where((b) => b.status?.toUpperCase() == selectedStatus.toUpperCase())
          .toList();
    }

    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((b) {
        final vehicle = b.vehicles?.isNotEmpty == true ? b.vehicles![0] : null;
        final customer = b.customer;
        final service = b.services?.isNotEmpty == true ? b.services![0] : null;

        return (customer?.firstName?.toLowerCase().contains(query) ?? false) ||
            (customer?.lastName?.toLowerCase().contains(query) ?? false) ||
            (vehicle?.brand?.toLowerCase().contains(query) ?? false) ||
            (vehicle?.model?.toLowerCase().contains(query) ?? false) ||
            (service?.name.toLowerCase().contains(query) ?? false) ||
            (b.id?.toString().contains(query) ?? false);
      }).toList();
    }

    return filtered;
  }

  List<Booking> get filteredMyBookings {
    var filtered = myBookings;

    if (selectedVehicleVin != null && selectedVehicleVin != 'All') {
      filtered = filtered.where((b) {
        return b.vehicles?.any((v) => v.vin == selectedVehicleVin) ?? false;
      }).toList();
    }

    if (selectedStatus != 'All') {
      filtered = filtered
          .where((b) => b.status?.toUpperCase() == selectedStatus.toUpperCase())
          .toList();
    }

    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((b) {
        final vehicle = b.vehicles?.isNotEmpty == true ? b.vehicles![0] : null;
        final service = b.services?.isNotEmpty == true ? b.services![0] : null;

        return (vehicle?.brand?.toLowerCase().contains(query) ?? false) ||
            (vehicle?.model?.toLowerCase().contains(query) ?? false) ||
            (service?.name.toLowerCase().contains(query) ?? false) ||
            (b.id?.toString().contains(query) ?? false);
      }).toList();
    }

    return filtered;
  }

  BookingState copyWith({
    bool? isLoading,
    bool? isAssigning,
    bool? isCancelling,
    String? successMessage,
    DashboardEntity? dashboardData,
    List<Booking>? allBookings,
    List<Booking>? bookingsByDate,
    List<Booking>? myBookings,
    bool? hasReachedMax,
    String? searchQuery,
    String? selectedStatus,
    Failure? failure,
    bool clearFailure = false,
    bool clearSuccessMessage = false,
    List<User>? availableTechnicians,
    List<User>? selectedTechnicians,
    List<User>? availableEngineers,
    User? selectedEngineer,
    bool clearEngineer = false,
    DateTime? selectedScheduleTime,
    bool clearScheduleTime = false,
    String? technicianSearchQuery,
    String? staffRoleFilter,
    DateTime? searchDate,
    String? selectedVehicleVin,
    bool clearVehicleVin = false,
  }) {
    return BookingState(
      isLoading: isLoading ?? this.isLoading,
      isAssigning: isAssigning ?? this.isAssigning,
      isCancelling: isCancelling ?? this.isCancelling,
      successMessage:
          clearSuccessMessage ? null : (successMessage ?? this.successMessage),
      dashboardData: dashboardData ?? this.dashboardData,
      allBookings: allBookings ?? this.allBookings,
      bookingsByDate: bookingsByDate ?? this.bookingsByDate,
      myBookings: myBookings ?? this.myBookings,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      failure: clearFailure ? null : (failure ?? this.failure),
      availableTechnicians: availableTechnicians ?? this.availableTechnicians,
      selectedTechnicians: selectedTechnicians ?? this.selectedTechnicians,
      availableEngineers: availableEngineers ?? this.availableEngineers,
      selectedEngineer:
          clearEngineer ? null : (selectedEngineer ?? this.selectedEngineer),
      selectedScheduleTime: clearScheduleTime
          ? null
          : (selectedScheduleTime ?? this.selectedScheduleTime),
      technicianSearchQuery:
          technicianSearchQuery ?? this.technicianSearchQuery,
      staffRoleFilter: staffRoleFilter ?? this.staffRoleFilter,
      searchDate: searchDate ?? this.searchDate,
      selectedVehicleVin: clearVehicleVin ? null : (selectedVehicleVin ?? this.selectedVehicleVin),
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        isAssigning,
        isCancelling,
        successMessage,
        dashboardData,
        allBookings,
        bookingsByDate,
        myBookings,
        hasReachedMax,
        searchQuery,
        selectedStatus,
        failure,
        availableTechnicians,
        selectedTechnicians,
        availableEngineers,
        selectedEngineer,
        selectedScheduleTime,
        technicianSearchQuery,
        staffRoleFilter,
        searchDate,
        selectedVehicleVin,
      ];
}
