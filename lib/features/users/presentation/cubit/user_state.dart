part of 'user_cubit.dart';

sealed class UserState extends Equatable {
  const UserState();
  @override
  List<Object?> get props => [];
}

final class UserInitial extends UserState {}

final class UserLoading extends UserState {}

final class UserLoaded extends UserState {
  final List<User> allUsers;
  final UserRole selectedRole;
  final int currentPage;
  final bool hasReachedMax;
  final String? loadingUserEmail;
  final bool errorAccord;
  final Failure? failure;

  const UserLoaded({
    required this.allUsers,
    this.selectedRole = UserRole.all,
    this.currentPage = 1,
    this.hasReachedMax = false,
    this.loadingUserEmail,
    this.errorAccord = false,
    this.failure,
  });

  List<User> get filteredUsers {
    if (selectedRole == UserRole.all) return allUsers;
    return allUsers.where((u) => u.role == selectedRole).toList();
  }

  UserLoaded copyWith({
    List<User>? allUsers,
    UserRole? selectedRole,
    int? currentPage,
    bool? hasReachedMax,
    String? loadingUserEmail, // أزلنا الـ final لنتمكن من تصفيره
    bool? errorAccord,
    Failure? failure,
  }) {
    return UserLoaded(
      allUsers: allUsers ?? this.allUsers,
      selectedRole: selectedRole ?? this.selectedRole,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      // هنا التعديل: نأخذ القيمة كما هي حتى لو كانت null
      loadingUserEmail: loadingUserEmail,
      errorAccord: errorAccord ?? this.errorAccord,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [
    allUsers,
    selectedRole,
    currentPage,
    hasReachedMax,
    loadingUserEmail,
    errorAccord,
    failure,
  ];
}

final class UserDeleted extends UserState {}

final class UserReActivated extends UserState {}

final class UserUpdated extends UserState {
  final User user;
  const UserUpdated({required this.user});
  @override
  List<Object> get props => [user];
}

final class UserEventError extends UserState {
  final Failure failure;
  const UserEventError({required this.failure});
  @override
  List<Object> get props => [failure];
}
