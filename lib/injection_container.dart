import 'package:car_fix_app/core/bloc/image_cubit.dart';
import 'package:car_fix_app/core/bloc/setting_cubit.dart';
import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/features/auth/data/model/user_local_model.dart';
import 'package:car_fix_app/features/auth/data/repositories/auth_repository_imp.dart';
import 'package:car_fix_app/features/auth/data/source/remote_data_source.dart';
import 'package:car_fix_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:car_fix_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/otp_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/reset_password.dart';
import 'package:car_fix_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:car_fix_app/features/booking/data/model/booking_local_model.dart';
import 'package:car_fix_app/features/booking/data/model/dashboard_local_model.dart';
import 'package:car_fix_app/features/booking/data/repositories/booking_repository_imp.dart';
import 'package:car_fix_app/features/booking/data/source/booking_local_data_source.dart';
import 'package:car_fix_app/features/booking/data/source/booking_remote_data_source.dart';
import 'package:car_fix_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:car_fix_app/features/booking/domain/usecases/get_all_booking.dart';
import 'package:car_fix_app/features/booking/domain/usecases/get_dashboard_info.dart';
import 'package:car_fix_app/features/booking/presentation/cubit/booking_cubit.dart';
import 'package:car_fix_app/features/inventory/presentation/cubit/item_cubit.dart';
import 'package:car_fix_app/features/services/data/repositories/service_repository_imp.dart';
import 'package:car_fix_app/features/services/data/source/service_local_datasource.dart';
import 'package:car_fix_app/features/services/data/source/service_remote_datasource.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';
import 'package:car_fix_app/features/services/domain/usecases/create_service.dart';
import 'package:car_fix_app/features/services/domain/usecases/delete_service.dart';
import 'package:car_fix_app/features/services/domain/usecases/get_all_services.dart';
import 'package:car_fix_app/features/services/domain/usecases/get_deactivated_services.dart';
import 'package:car_fix_app/features/services/domain/usecases/get_service.dart';
import 'package:car_fix_app/features/services/domain/usecases/patch_service_image.dart';
import 'package:car_fix_app/features/services/domain/usecases/reactivate_service.dart';
import 'package:car_fix_app/features/services/domain/usecases/update_service.dart';
import 'package:car_fix_app/features/services/presentation/cubit/service_cubit.dart';
import 'package:car_fix_app/features/users/data/repositories/user_repository_imp.dart';
import 'package:car_fix_app/features/users/data/source/user_local_datasource.dart';
import 'package:car_fix_app/features/users/domain/repositories/user_repository.dart';
import 'package:car_fix_app/features/users/domain/usecases/deactive_user_useCase.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_customers.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_enineers.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_technicians.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_user_usecase.dart';
import 'package:car_fix_app/features/users/domain/usecases/myInfo_usecase.dart';
import 'package:car_fix_app/features/users/domain/usecases/reactive_user_usecase.dart';
import 'package:car_fix_app/features/users/domain/usecases/update_profile_photo.dart';
import 'package:car_fix_app/features/users/domain/usecases/update_user.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/booking/domain/usecases/assign_staff_usecase.dart';
import 'features/booking/domain/usecases/get_bookings_by_date.dart';
import 'features/booking/domain/usecases/get_my_bookings.dart';
import 'features/inventory/data/repositories/item_repository_imp.dart';
import 'features/inventory/data/source/item_remote_dataSource.dart';
import 'features/inventory/domain/repositories/item_repository.dart';
import 'features/inventory/domain/usecases/assign_to_service.dart';
import 'features/inventory/domain/usecases/create_item.dart';
import 'features/inventory/domain/usecases/delete_item.dart';
import 'features/inventory/domain/usecases/get_all_items.dart';
import 'features/inventory/domain/usecases/update_item.dart';
import 'features/services/data/model/service_local_model.dart';
import 'features/users/data/source/user_remote_datasource.dart';
import 'features/users/presentation/cubit/user_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  ////////// External //////////
  final sharedPreferences = await SharedPreferences.getInstance();
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open([
    ServiceLocalModelSchema,
    UserLocalModelSchema,
    BookingLocalSchema,
    DashboardLocalSchema,
  ], directory: dir.path);
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => isar);
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance());

  ////////// Core //////////
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImp(connectionChecker: sl()),
  );

  ////////// AuthFeatures //////////
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImp(client: sl(), sharedPreferences: sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImp(
      networkInfo: sl(),
      authRemoteDataSource: sl(),
      sharedPreferences: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(authRepository: sl()));
  sl.registerLazySingleton(() => RegisterUseCase(authRepository: sl()));
  sl.registerLazySingleton(() => RequestOTPUseCase(authRepository: sl()));
  sl.registerLazySingleton(() => VerifyOTPUseCase(authRepository: sl()));
  sl.registerLazySingleton(() => ResetPasswordUseCase(authRepository: sl()));
  sl.registerLazySingleton(() => LogOutUseCase(authRepository: sl()));

  // Cubit
  sl.registerFactory(
    () => AuthCubit(
      loginUseCase: sl(),
      requestOTPUseCase: sl(),
      verifyOTPUseCase: sl(),
      resetPasswordUseCase: sl(),
      registerUseCase: sl(),
      logOutUseCase: sl(),
    ),
  );

  ////////// ServiceFeatures //////////
  // Data sources
  sl.registerLazySingleton<ServiceRemoteDataSource>(
    () => ServiceRemoteDataSourceImpl(client: sl(), sharedPreferences: sl()),
  );
  sl.registerLazySingleton<ServiceLocalDataSource>(
    () => ServiceLocalDataSourceImpl(sharedPreferences: sl(), isar: sl()),
  );

  // Repository
  sl.registerLazySingleton<ServiceRepository>(
    () => ServiceRepositoryImp(
      networkInfo: sl(),
      serviceRemoteDataSource: sl(),
      serviceLocalDataSource: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllServicesUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetServiceUseCase(repository: sl()));
  sl.registerLazySingleton(() => CreateServiceUseCase(repository: sl()));
  sl.registerLazySingleton(() => UpdateServiceUseCase(repository: sl()));
  sl.registerLazySingleton(() => DeleteServiceUseCase(repository: sl()));
  sl.registerLazySingleton(() => PatchServiceImageUseCase(repository: sl()));
  sl.registerLazySingleton(
    () => GetDeactivatedServicesUseCase(repository: sl()),
  );
  sl.registerLazySingleton(() => ReactivateServiceUseCase(repository: sl()));

  // Cubits
  sl.registerFactory(
    () => ServiceCubit(
      getAllServicesUseCase: sl(),
      createServiceUseCase: sl(),
      updateServiceUseCase: sl(),
      deleteServiceUseCase: sl(),
      patchServiceImageUseCase: sl(),
      getDeactivatedServicesUseCase: sl(),
      reactivateServiceUseCase: sl(),
    ),
  );
  sl.registerFactory(() => ServiceFormCubit(null));

  ////////// UserFeatures //////////
  // Data sources
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImp(client: sl(), sharedPreferences: sl()),
  );
  sl.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImp(isar: sl()),
  );

  // Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImp(networkInfo: sl(), remote: sl(), local: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllUserUseCase(userRepository: sl()));
  sl.registerLazySingleton(
    () => GetAllTechniciansUseCase(userRepository: sl()),
  );
  sl.registerLazySingleton(() => GetAllCustomersUseCase(userRepository: sl()));
  sl.registerLazySingleton(() => GetAllEngineersUseCase(userRepository: sl()));
  sl.registerLazySingleton(() => GetMyInfoUseCase(userRepository: sl()));
  sl.registerLazySingleton(() => DeActiveUserUseCase(userRepository: sl()));
  sl.registerLazySingleton(() => ReActiveUserUseCase(userRepository: sl()));
  sl.registerLazySingleton(() => UpdateUserUseCase(userRepository: sl()));
  sl.registerLazySingleton(
    () => UpdateProfilePhotoUseCase(userRepository: sl()),
  );

  // Cubit
  sl.registerFactory(
    () => UserCubit(
      getAllCustomersUseCase: sl(),
      getAllEngineersUseCase: sl(),
      getAllTechniciansUseCase: sl(),
      getAllUserUseCase: sl(),
      getMyInfoUseCase: sl(),
      deActiveUserUseCase: sl(),
      reActiveUserUseCase: sl(),
      updateProfilePhotoUseCase: sl(),
      updateUserUseCase: sl(),
    ),
  );

  ////////// InventoryFeatures //////////
  // Data sources
  sl.registerLazySingleton<ItemRemoteDatasource>(
    () => ItemRemoteDatasourceImp(client: sl(), sharedPreferences: sl()),
  );

  // Repository
  sl.registerLazySingleton<ItemRepository>(
    () => ItemRepositoryImp(networkInfo: sl(), itemRemoteDatasource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllItemsUseCase(itemRepository: sl()));
  sl.registerLazySingleton(() => AssignToServiceUseCase(itemRepository: sl()));
  sl.registerLazySingleton(() => CreateItemUseCase(itemRepository: sl()));
  sl.registerLazySingleton(() => UpdateItemUseCase(itemRepository: sl()));
  sl.registerLazySingleton(() => DeleteItemUseCase(itemRepository: sl()));

  // Cubit
  sl.registerFactory(
    () => ItemCubit(
      getAllItemsUseCase: sl(),
      assignToServiceUseCase: sl(),
      createItemUseCase: sl(),
      updateItemUseCase: sl(),
      deleteItemUseCase: sl(),
    ),
  );

  ////////// BookingFeatures //////////
  // Data sources
  sl.registerLazySingleton<BookingRemoteDataSource>(
    () => BookingRemoteDataSourceImpl(client: sl(), sharedPreferences: sl()),
  );
  sl.registerLazySingleton<BookingLocalDatasource>(
    () => BookingLocalDatasourceImpl(isar: sl()),
  );

  // Repository
  sl.registerLazySingleton<BookingRepository>(
    () => BookingRepositoryImp(
      networkInfo: sl(),
      bookingRemoteDataSource: sl(),
      bookingLocalDatasource: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllBookingUseCase(bookingRepository: sl()));
  sl.registerLazySingleton(() => GetDashboardInfo(bookingRepository: sl()));
  sl.registerLazySingleton(() => AssignStaffUseCase(bookingRepository: sl()));
  sl.registerLazySingleton(() => GetBookingsByDateUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetMyBookingsUseCase(bookingRepository: sl()));

  // Cubit
  sl.registerFactory(
    () => BookingCubit(
      getAllBookingUseCase: sl(),
      getDashboardInfoUseCase: sl(),
      assignStaffUseCase: sl(),
      getBookingsByDateUseCase: sl(),
      getMyBookingsUseCase: sl(),
    ),
  );

  ////////// Common/Global Cubits //////////
  sl.registerFactory(() => ImageCubit());
  sl.registerFactory(() => SettingsCubit());
}
