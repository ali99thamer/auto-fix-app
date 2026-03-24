import 'package:bloc/bloc.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/users/domain/usecases/deactive_user_useCase.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_customers.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_enineers.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_technicians.dart';
import 'package:car_fix_app/features/users/domain/usecases/get_all_user_usecase.dart';
import 'package:car_fix_app/features/users/domain/usecases/myInfo_usecase.dart';
import 'package:car_fix_app/features/users/domain/usecases/reactive_user_usecase.dart';
import 'package:car_fix_app/features/users/domain/usecases/update_profile_photo.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/enums/user_role.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/usecases/update_user.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final GetMyInfoUseCase getMyInfoUseCase;
  final GetAllUserUseCase getAllUserUseCase;
  final ReActiveUserUseCase reActiveUserUseCase;
  final DeActiveUserUseCase deActiveUserUseCase;
  final UpdateProfilePhotoUseCase updateProfilePhotoUseCase;
  final GetAllTechniciansUseCase getAllTechniciansUseCase;
  final GetAllCustomersUseCase getAllCustomersUseCase;
  final GetAllEngineersUseCase getAllEngineersUseCase;
  final UpdateUserUseCase updateUserUseCase;

  UserCubit({
    required this.updateProfilePhotoUseCase,
    required this.deActiveUserUseCase,
    required this.reActiveUserUseCase,
    required this.getAllUserUseCase,
    required this.getMyInfoUseCase,
    required this.getAllEngineersUseCase,
    required this.getAllTechniciansUseCase,
    required this.getAllCustomersUseCase,
    required this.updateUserUseCase,
  }) : super(UserInitial());

  static const int _paginationLimit = 10;

  // --- تصفية المستخدمين حسب الدور ---
  void filterUsersByRole(UserRole role) {
    if (state is UserLoaded) {
      emit((state as UserLoaded).copyWith(selectedRole: role));
    }
  }

  // --- جلب معلومات الملف الشخصي ---
  Future<void> getMyInfo() async {
    emit(UserLoading());
    final result = await getMyInfoUseCase();
    result.fold(
      (failure) => emit(UserEventError(failure: failure)),
      (user) => emit(UserUpdated(user: user)),
    );
  }

  // --- تفعيل المستخدم (Re-activate) ---
  Future<void> reactiveUser({required String email}) async {
    final currentState = state;
    if (currentState is! UserLoaded) return;

    emit(currentState.copyWith(loadingUserEmail: email, errorAccord: false));

    final result = await reActiveUserUseCase(email: email);

    result.fold(
      (failure) {
        emit(UserEventError(failure: failure));
        emit(currentState.copyWith(loadingUserEmail: null, errorAccord: true));
      },
      (_) {
        final List<User> updatedUsersList = List.from(currentState.allUsers);

        final index = updatedUsersList.indexWhere(
          (user) => user.email == email,
        );
        if (index != -1) {
          updatedUsersList[index] = updatedUsersList[index].copyWith(
            isActive: true,
          );
        }

        emit(UserReActivated());
        emit(
          currentState.copyWith(
            allUsers: updatedUsersList,
            loadingUserEmail: null,
          ),
        );
      },
    );
  }

  // --- تعطيل المستخدم (De-activate) ---
  Future<void> deActiveUser({required String email}) async {
    final currentState = state;
    if (currentState is! UserLoaded) return;

    emit(currentState.copyWith(loadingUserEmail: email, errorAccord: false));

    final result = await deActiveUserUseCase(email: email);

    result.fold(
      (failure) {
        emit(UserEventError(failure: failure));
        emit(currentState.copyWith(loadingUserEmail: null, errorAccord: true));
      },
      (_) {
        final List<User> updatedUsersList = List.from(currentState.allUsers);

        final index = updatedUsersList.indexWhere(
          (user) => user.email == email,
        );
        if (index != -1) {
          updatedUsersList[index] = updatedUsersList[index].copyWith(
            isActive: false,
          );
        }

        emit(UserDeleted());
        emit(
          currentState.copyWith(
            allUsers: updatedUsersList,
            loadingUserEmail: null,
          ),
        );
      },
    );
  }

  // --- تحديث معلومات المستخدم ---
  Future<void> updateUserInfo({required User user}) async {
    emit(UserLoading());
    final result = await updateUserUseCase(user: user);
    result.fold(
      (failure) => emit(UserEventError(failure: failure)),
      (updatedUser) => emit(UserUpdated(user: updatedUser)),
    );
  }

  // --- تحديث صورة الملف الشخصي ---
  Future<void> updateUserProfilePhoto({required String imagePath}) async {
    emit(UserLoading());
    final result = await updateProfilePhotoUseCase(imagePath: imagePath);
    result.fold(
      (failure) => emit(UserEventError(failure: failure)),
      (updatedUser) => emit(UserUpdated(user: updatedUser)),
    );
  }

  // --- جلب جميع المستخدمين (للتحديث أو الصفحة الأولى) ---
  Future<void> getAllUsers({required int page, required int limit}) async {
    final currentState = state;

    if (page == 1) emit(UserLoading());

    final result = await getAllUserUseCase(page: page, limit: limit);

    result.fold((failure) => emit(UserEventError(failure: failure)), (
      newUsers,
    ) {
      final hasReachedMax = newUsers.length < limit;

      if (currentState is UserLoaded && page > 1) {
        emit(
          currentState.copyWith(
            allUsers: [...currentState.allUsers, ...newUsers],
            currentPage: page,
            hasReachedMax: hasReachedMax,
          ),
        );
      } else {
        emit(
          UserLoaded(
            allUsers: newUsers,
            currentPage: page,
            hasReachedMax: hasReachedMax,
          ),
        );
      }
    });
  }

  // --- جلب الصفحة التالية (Pagination) ---
  Future<void> fetchNextPage() async {
    final currentState = state;

    if (currentState is! UserLoaded ||
        currentState.hasReachedMax ||
        currentState.selectedRole != UserRole.all)
      return;

    final nextPage = currentState.currentPage + 1;

    final result = await getAllUserUseCase(
      page: nextPage,
      limit: _paginationLimit,
    );

    result.fold(
      (failure) {
        emit(UserEventError(failure: failure));
        emit(currentState.copyWith(errorAccord: true));
      },
      (newUsers) {
        final hasReachedMax = newUsers.length < _paginationLimit;

        emit(
          currentState.copyWith(
            allUsers: [...currentState.allUsers, ...newUsers],
            currentPage: nextPage,
            hasReachedMax: hasReachedMax,
          ),
        );
      },
    );
  }

  // --- جلب المستخدمين حسب الدور ---
  Future<void> getAllOrCustomersOrTechniciansOrEngineers({
    required String role,
  }) async {
    emit(UserLoading());
    final result = await _useCaseByRole(role)();
    result.fold(
      (failure) => emit(UserEventError(failure: failure)),
      (users) => emit(UserLoaded(allUsers: users)),
    );
  }

  // --- مساعد لاختيار UseCase حسب الدور ---
  dynamic _useCaseByRole(String role) {
    switch (role) {
      case "customer":
        return getAllCustomersUseCase;
      case "technician":
        return getAllTechniciansUseCase;
      case "engineer":
        return getAllEngineersUseCase;
      default:
        throw Exception("Invalid role: $role");
    }
  }
}
