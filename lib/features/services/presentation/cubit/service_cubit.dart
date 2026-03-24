import 'package:bloc/bloc.dart';
import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:car_fix_app/features/services/domain/usecases/create_service.dart';
import 'package:car_fix_app/features/services/domain/usecases/delete_service.dart';
import 'package:car_fix_app/features/services/domain/usecases/get_all_services.dart';
import 'package:car_fix_app/features/services/domain/usecases/get_deactivated_services.dart';
import 'package:car_fix_app/features/services/domain/usecases/patch_service_image.dart';
import 'package:car_fix_app/features/services/domain/usecases/reactivate_service.dart';
import 'package:car_fix_app/features/services/domain/usecases/update_service.dart';
import 'package:equatable/equatable.dart';

part 'service_state.dart';

class ServiceCubit extends Cubit<ServiceState> {
  final GetAllServicesUseCase getAllServicesUseCase;
  final GetDeactivatedServicesUseCase getDeactivatedServicesUseCase;
  final CreateServiceUseCase createServiceUseCase;
  final UpdateServiceUseCase updateServiceUseCase;
  final DeleteServiceUseCase deleteServiceUseCase;
  final PatchServiceImageUseCase patchServiceImageUseCase;
  final ReactivateServiceUseCase reactivateServiceUseCase;

  ServiceCubit({
    required this.getAllServicesUseCase,
    required this.getDeactivatedServicesUseCase,
    required this.createServiceUseCase,
    required this.updateServiceUseCase,
    required this.deleteServiceUseCase,
    required this.patchServiceImageUseCase,
    required this.reactivateServiceUseCase,
  }) : super(ServiceInitial());

  int _page = 1;
  bool _isFetching = false;

  Future<void> getAllServices({
    bool isLoadMore = false,
    int limit = 10,
    bool fetchAll = false,
  }) async {
    // check if we are fetching all services before
    if (fetchAll &&
        state is ServicesLoaded &&
        (state as ServicesLoaded).hasReachedMax) {
      return;
    }
    // check if we are already fetching services now
    if (_isFetching) return;

    final currentState = state;
    // below will init if we are fetch services before from the previous state
    List<Service> oldServices = [];
    ServiceType? currentCategory;
    String currentSearch = '';

    // if request asked to fetch all services, set limit to 1000
    final int effectiveLimit = fetchAll ? 1000 : limit;

    // check if user asked to load more services
    if (isLoadMore) {
      // check if we are already in Loaded state
      if (currentState is ServicesLoaded) {
        // check if we have reached the end of the list because this will be in the state
        if (currentState.hasReachedMax) return;
        /*
        If the maximum limit has not been reached, merge the new services with the existing ones to preserve the current state.
         Additionally, ensure all active filters, categories, and search queries are persisted across requests to maintain a seamless user experience.
         */
        oldServices = List.from(currentState.services);
        currentCategory = currentState.selectedCategory;
        currentSearch = currentState.searchQuery;
      }
    } else if (!fetchAll) {
      /*
      If we reached here that's mean this is the first time to fetch service with limit
      so we will emit the loading state
       */
      _page = 1;
      emit(ServiceLoading());
    }

    _isFetching = true;
    final result = await getAllServicesUseCase(
      page: fetchAll ? 1 : _page,
      limit: effectiveLimit,
    );
    _isFetching = false;

    result.fold(
      (failure) {
        if (!isLoadMore && !fetchAll) {
          emit(ServiceFailure(failure: failure));
        }
      },
      (newServices) {
        if (!fetchAll) _page++;

        final List<Service> updatedList = (isLoadMore || fetchAll)
            ? oldServices
            : [];

        for (var service in newServices) {
          if (!updatedList.any((s) => s.name == service.name)) {
            updatedList.add(service);
          }
        }

        emit(
          ServicesLoaded(
            services: updatedList,
            hasReachedMax: fetchAll || newServices.length < effectiveLimit,
            selectedCategory: currentCategory,
            searchQuery: currentSearch,
            // نعتبر البيانات من الكاش إذا فشل الاتصال وسحبنا من Repository (هذا المنطق يدار في Repo)
            isFromCache: false,
          ),
        );
      },
    );
  }

  Future<void> getDeactivatedServices({
    bool isLoadMore = false,
    int limit = 10,
  }) async {
    if (_isFetching) return;

    final currentState = state;
    List<Service> oldServices = [];

    if (isLoadMore) {
      if (currentState is DeactivatedServicesLoaded) {
        if (currentState.hasReachedMax) return;
        oldServices = currentState.services;
      }
    } else {
      _page = 1;
      emit(ServiceLoading());
    }

    _isFetching = true;
    final result = await getDeactivatedServicesUseCase(
      page: _page,
      limit: limit,
    );
    _isFetching = false;

    result.fold(
      (failure) {
        emit(ServiceFailure(failure: failure));
      },
      (services) {
        _page++;
        final List<Service> allServices = isLoadMore
            ? [...oldServices, ...services]
            : services;
        emit(
          DeactivatedServicesLoaded(
            services: allServices,
            hasReachedMax: services.length < limit,
          ),
        );
      },
    );
  }

  // --- العمليات (Operations) ---

  Future<void> reactivateService(String serviceName) async {
    if (state is! DeactivatedServicesLoaded) return;
    final currentState = state as DeactivatedServicesLoaded;
    final oldServices = List<Service>.from(currentState.services);

    final updatedList = oldServices
        .where((s) => s.name != serviceName)
        .toList();
    emit(currentState.copyWith(services: updatedList));

    final result = await reactivateServiceUseCase(serviceName);

    result.fold(
      (failure) {
        emit(currentState.copyWith(services: oldServices));
        emit(ServiceFailure(failure: failure));
      },
      (_) {
        emit(
          const ServiceOperationSuccess(
            message: "تمت إعادة تفعيل الخدمة بنجاح",
          ),
        );
        emit(currentState.copyWith(services: updatedList));
      },
    );
  }

  Future<void> createService(Service service, {String? imagePath}) async {
    emit(ServiceLoading());
    final result = await createServiceUseCase(service, imagePath: imagePath);
    result.fold((failure) => emit(ServiceFailure(failure: failure)), (_) {
      emit(
        const ServiceOperationSuccess(message: "Service Created Successfully"),
      );
      getAllServices();
    });
  }

  Future<void> updateService(
    Service service, {
    required String oldName,
    String? imagePath,
  }) async {
    final currentState = state as ServicesLoaded;
    emit(ServiceLoading());

    final oldServices = List<Service>.from(currentState.services);

    final result = await updateServiceUseCase(
      service,
      imagePath: imagePath,
      oldName: oldName,
    );
    result.fold(
      (failure) {
        emit(ServiceFailure(failure: failure));
        emit(currentState.copyWith(services: oldServices));
      },
      (service) {
        final updatedList = oldServices.map((s) {
          return s.name == oldName ? service : s;
        }).toList();

        emit(
          const ServiceOperationSuccess(
            message: "Service Updated Successfully",
          ),
        );
        emit(currentState.copyWith(services: updatedList));
      },
    );
  }

  Future<void> deleteService(String name) async {
    if (state is! ServicesLoaded) return;
    final currentState = state as ServicesLoaded;
    final oldServices = List<Service>.from(currentState.services);
    final updatedList = oldServices.where((s) => s.name != name).toList();
    final result = await deleteServiceUseCase(name);
    result.fold(
      (failure) {
        emit(currentState.copyWith(services: oldServices));
        emit(ServiceFailure(failure: failure));
      },
      (_) {
        emit(const ServiceOperationSuccess(message: "تم الحذف بنجاح"));
        emit(currentState.copyWith(services: updatedList));
      },
    );
  }

  Future<void> patchServiceImage(String id, String imagePath) async {
    emit(ServiceLoading());
    final result = await patchServiceImageUseCase(id, imagePath);
    result.fold(
      (failure) => emit(ServiceFailure(failure: failure)),
      (_) => emit(
        const ServiceOperationSuccess(message: "Image Updated Successfully"),
      ),
    );
  }

  // --- الفلترة والبحث ---

  void filterByCategory(ServiceType? category) {
    if (state is ServicesLoaded) {
      final currentState = state as ServicesLoaded;
      emit(
        currentState.copyWith(
          selectedCategory: category,
          clearCategory: category == null,
        ),
      );
    }
  }

  void search(String query) {
    final currentState = state;
    if (currentState is ServicesLoaded) {
      emit(currentState.copyWith(searchQuery: query));
    } else if (currentState is DeactivatedServicesLoaded) {
      emit(currentState.copyWith(searchQuery: query));
    }
  }
}
