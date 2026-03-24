part of 'service_cubit.dart';

abstract class ServiceState extends Equatable {
  const ServiceState();

  @override
  List<Object?> get props => [];
}

class ServiceInitial extends ServiceState {}

class ServiceLoading extends ServiceState {}

class ServicesLoaded extends ServiceState {
  final List<Service> services;
  final bool hasReachedMax;
  final ServiceType? selectedCategory;
  final String searchQuery;
  final bool isFromCache; // تم التمييز إذا كانت البيانات من الكاش

  const ServicesLoaded({
    required this.services,
    this.hasReachedMax = false,
    this.selectedCategory,
    this.searchQuery = '',
    this.isFromCache = false,
  });

  List<Service> get filteredServices {
    var filtered = services;

    if (selectedCategory != null) {
      filtered = filtered.where((s) => s.type == selectedCategory).toList();
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (s) => s.name.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    return filtered;
  }

  ServicesLoaded copyWith({
    List<Service>? services,
    bool? hasReachedMax,
    ServiceType? selectedCategory,
    bool? clearCategory,
    String? searchQuery,
    bool? isFromCache,
  }) {
    return ServicesLoaded(
      services: services ?? this.services,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      selectedCategory: (clearCategory == true)
          ? null
          : selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
      isFromCache: isFromCache ?? this.isFromCache,
    );
  }

  @override
  List<Object?> get props => [
    services,
    hasReachedMax,
    selectedCategory,
    searchQuery,
    isFromCache,
  ];
}

class DeactivatedServicesLoaded extends ServiceState {
  final List<Service> services;
  final bool hasReachedMax;
  final String searchQuery;

  const DeactivatedServicesLoaded({
    required this.services,
    this.hasReachedMax = false,
    this.searchQuery = '',
  });

  List<Service> get filteredServices {
    if (searchQuery.isEmpty) {
      return services;
    }
    return services
        .where((s) => s.name.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
  }

  DeactivatedServicesLoaded copyWith({
    List<Service>? services,
    bool? hasReachedMax,
    String? searchQuery,
  }) {
    return DeactivatedServicesLoaded(
      services: services ?? this.services,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object> get props => [services, hasReachedMax, searchQuery];
}

class ServiceOperationSuccess extends ServiceState {
  final String message;
  const ServiceOperationSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class ServiceFailure extends ServiceState {
  final Failure failure;
  const ServiceFailure({required this.failure});

  @override
  List<Object> get props => [failure];
}
