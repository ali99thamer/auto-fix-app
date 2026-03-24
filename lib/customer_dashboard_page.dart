import 'package:car_fix_app/core/enums/user_role.dart';
import 'package:car_fix_app/core/widgets/quick_access_grid.dart';
import 'package:car_fix_app/core/widgets/upcoming_service_card.dart';
import 'package:car_fix_app/core/widgets/vehicle_selector.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:car_fix_app/features/auth/presentation/widgets/first_time_password_change_widget.dart';
import 'package:car_fix_app/features/booking/presentation/cubit/booking_cubit.dart';
import 'package:car_fix_app/features/booking/presentation/pages/my_bookings_history_page.dart';
import 'package:car_fix_app/features/booking/presentation/widgets/browse_services_grid.dart';
import 'package:car_fix_app/features/users/presentation/cubit/user_cubit.dart';
import 'package:car_fix_app/features/users/presentation/pages/profile_user_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/widgets/loading_overlay.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'l10n/app_localizations.dart';

class CustomerDashboardPage extends StatefulWidget {
  final User user;
  const CustomerDashboardPage({super.key, required this.user});

  @override
  State<CustomerDashboardPage> createState() => _CustomerDashboardPageState();
}

class _CustomerDashboardPageState extends State<CustomerDashboardPage> {
  late User user;

  @override
  void initState() {
    super.initState();
    user = widget.user;
    // Initial fetch for dashboard data
    context.read<BookingCubit>().getDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LogOutSuccess) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginPage()),
            (route) => false,
          );
        } else if (state is PasswordResetSuccess) {
          setState(() {
            user = user.copyWith(isFirstTimeLogin: false);
          });
        }
      },
      child: BlocBuilder<BookingCubit, BookingState>(
        builder: (context, state) {
          return LoadingOverlay(
            isLoading: state.isLoading && state.dashboardData == null,
            child: Stack(
              children: [
                BlocBuilder<UserCubit, UserState>(
                  builder: (context, userState) {
                    if (userState is UserUpdated) {
                      user = userState.user;
                    }
                    return Scaffold(
                      backgroundColor: const Color(0xFFF8FAFC),
                      body: SafeArea(
                        child: RefreshIndicator(
                          onRefresh: () async {
                            await context
                                .read<BookingCubit>()
                                .getDashboardData();
                          },
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 20),
                                _buildHeader(context, l10n),
                                const SizedBox(height: 24),
                                const VehicleSelector(),
                                const SizedBox(height: 32),
                                _buildSectionTitle(
                                  l10n.upcomingServiceTitle,
                                  l10n.seeAll,
                                  () {},
                                ),
                                const SizedBox(height: 16),
                                const UpcomingServiceCard(),
                                const SizedBox(height: 32),
                                _buildSectionTitle(
                                  l10n.browseServicesTitle,
                                  null,
                                  null,
                                ),
                                const SizedBox(height: 16),
                                const BrowseServicesGrid(),
                                const SizedBox(height: 32),
                                Text(
                                  l10n.quickAccessTitle,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const QuickAccessGrid(),
                                const SizedBox(height: 100),
                              ],
                            ),
                          ),
                        ),
                      ),
                      bottomNavigationBar: _buildBottomNavBar(context, l10n),
                    );
                  },
                ),
                if (user.isFirstTimeLogin && user.role != UserRole.admin)
                  Container(
                    color: Colors.black.withAlpha(128),
                    alignment: Alignment.bottomCenter,
                    child: FirstTimePasswordChangeWidget(email: user.email),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    String greetingPrefix;
    if (hour < 12) {
      greetingPrefix = l10n.goodMorning;
    } else if (hour < 17) {
      greetingPrefix = l10n.goodAfternoon;
    } else if (hour < 21) {
      greetingPrefix = l10n.goodEvening;
    } else {
      greetingPrefix = l10n.goodNight;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              greetingPrefix,
              style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
            ),
            Text(
              user.firstName ?? 'Customer',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(
    String title,
    String? actionText,
    VoidCallback? onAction,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
        ),
        if (actionText != null)
          TextButton(
            onPressed: onAction,
            child: Text(
              actionText,
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildBottomNavBar(BuildContext context, AppLocalizations l10n) {
    return BottomNavigationBar(
      onTap: (index) {
        if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileUserPage(user: user),
            ),
          );
        }
        if (index == 1) {
          context.read<BookingCubit>().getMyBookings();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MyBookingsHistoryPage(),
            ),
          );
        }
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      unselectedItemColor: const Color(0xFF94A3B8),
      showUnselectedLabels: true,
      currentIndex: 0,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home_filled),
          label: l10n.navHome,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.calendar_month),
          label: l10n.navBookings,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.directions_car),
          label: l10n.navVehicles,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person),
          label: l10n.navProfile,
        ),
      ],
    );
  }
}
