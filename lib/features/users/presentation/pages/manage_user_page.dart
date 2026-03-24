import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/users/presentation/widgets/user_loading_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums/message_type.dart';
import '../../../../core/enums/user_role.dart';
import '../../../../core/widgets/dialog_message.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/pages/add_user_page.dart';
import '../cubit/user_cubit.dart';
import '../widgets/user_filter_widget.dart';
import '../widgets/user_list_item.dart';

class ManageUserPage extends StatefulWidget {
  const ManageUserPage({super.key});

  @override
  State<ManageUserPage> createState() => _ManageUserPageState();
}

class _ManageUserPageState extends State<ManageUserPage> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingNextPage = false; // لمنع التكرار في الـ UI

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      _loadNextPage();
    }
  }

  Future<void> _loadNextPage() async {
    if (_isLoadingNextPage) return;

    final cubit = context.read<UserCubit>();
    final state = cubit.state;

    // تحقق من أن الحالة loaded ولم نصل للنهاية
    if (state is UserLoaded &&
        !state.hasReachedMax &&
        state.selectedRole == UserRole.all) {
      setState(() {
        _isLoadingNextPage = true;
      });

      await cubit.fetchNextPage();

      if (mounted) {
        setState(() {
          _isLoadingNextPage = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(l10n.manageUsersTitle),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const ScrollableRoleFilter(),
          Expanded(
            child: BlocConsumer<UserCubit, UserState>(
              listener: (context, state) {
                if (state is UserDeleted) {
                  _showDialog(context, l10n.userDeletedSuccess);
                }
                if (state is UserReActivated) {
                  _showDialog(context, l10n.userReactivatedSuccess);
                }
                if (state is UserUpdated) {
                  _showDialog(context, l10n.userUpdatedSuccess);
                }
                if (state is UserEventError) {
                  _showDialog(
                    context,
                    FailureMessage.mapFailureToMessage(state.failure, l10n),
                    type: MessageType.failure,
                  );
                }
              },
              builder: (context, state) {
                if (state is UserLoading) {
                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    padding: const EdgeInsets.only(
                      right: 8,
                      left: 8,
                      bottom: 100,
                    ),
                    itemBuilder: (_, __) => const UserShimmerSkeleton(),
                  );
                }

                if (state is UserLoaded) {
                  final users = state.filteredUsers;
                  final showPaginationLoader =
                      state.selectedRole == UserRole.all;

                  if (users.isEmpty) {
                    return Center(child: Text(l10n.noUsersFound));
                  }

                  return ListView.builder(
                    controller: _scrollController, // ربط الـ Controller
                    padding: const EdgeInsets.only(
                      right: 8,
                      left: 8,
                      bottom: 100,
                    ),
                    itemCount: (showPaginationLoader && !state.hasReachedMax)
                        ? users.length + 1
                        : users.length,
                    itemBuilder: (context, index) {
                      if (index >= users.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      }

                      final user = users[index];

                      return UserListItem(
                        // *** أضف هذا السطر لإجبار التحديث البصري ***
                        key: ValueKey('${user.email}_${user.isActive}'),
                        isLoading: state.loadingUserEmail == user.email,
                        user: user,
                        screenWidth: screenWidth,
                        onReactivate: () {
                          context.read<UserCubit>().reactiveUser(
                            email: user.email,
                          );
                        },
                        onDeactivate: () {
                          context.read<UserCubit>().deActiveUser(
                            email: user.email,
                          );
                        },
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<AuthCubit>(),
                child: const AddUserPage(),
              ),
            ),
          );
        },
        label: Text(l10n.newUserButton),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _showDialog(
    BuildContext context,
    String message, {
    MessageType type = MessageType.success,
  }) {
    showDialog(
      context: context,
      builder: (_) => MessageDialog(message: message, type: type),
    );
  }
}
