import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:car_fix_app/features/booking/presentation/pages/all_bookings_page.dart';
import 'package:car_fix_app/features/booking/presentation/pages/bookings_by_date_page.dart';
import 'package:car_fix_app/features/inventory/presentation/cubit/item_cubit.dart';
import 'package:car_fix_app/features/services/presentation/pages/manage_services_page.dart';
import 'package:car_fix_app/features/users/presentation/pages/manage_user_page.dart';
import 'package:car_fix_app/features/users/presentation/pages/profile_user_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../l10n/app_localizations.dart';
import 'core/texts/urls.dart';
import 'core/utils/auth_helper.dart';
import 'core/utils/general_helper.dart';
import 'core/widgets/loading_overlay.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/booking/presentation/cubit/booking_cubit.dart';
import 'features/inventory/presentation/pages/item_page.dart';
import 'features/users/presentation/cubit/user_cubit.dart';

class AdminDashboardPage extends StatefulWidget {
  final User user;
  const AdminDashboardPage({super.key, required this.user});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  late User user;

  @override
  void initState() {
    super.initState();
    user = widget.user;
    // استدعاء البيانات عند البدء
    context.read<BookingCubit>().getDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LogOutSuccess) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginPage()),
            (route) => false,
          );
        }
      },
      child: BlocBuilder<BookingCubit, BookingState>(
        builder: (context, state) {
          return LoadingOverlay(
            isLoading: state.isLoading && state.dashboardData == null,
            child: Stack(
              children: [
                BlocBuilder<UserCubit, UserState>(
                  builder: (context, state) {
                    if (state is UserUpdated) {
                      user = state.user;
                    }
                    return Scaffold(
                      backgroundColor: const Color(0xFFF8FAFC),
                      appBar: AppBar(
                        backgroundColor: Colors.transparent,
                        elevation: 0,
                        leading: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ProfileUserPage(user: user),
                                ),
                              );
                            },
                            child: _buildAvatar(radius: screenWidth * 0.07),
                          ),
                        ),
                        title: Text(
                          l10n.dashboardTitle,
                          style: const TextStyle(
                            color: Color(0xFF0F172A),
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        centerTitle: true,
                      ),
                      body: RefreshIndicator(
                        onRefresh: () async {
                          context.read<BookingCubit>().getDashboardData();
                        },
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              Text(
                                "${getTimeBasedGreeting(l10n)} ${user.firstName ?? ''}",
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                              Text(
                                l10n.dashboardSubtitle,
                                style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 24),
                              _buildStatsCards(l10n),
                              const SizedBox(height: 32),
                              Text(
                                l10n.quickActionsTitle,
                                style: TextStyle(
                                  fontSize: screenWidth * 0.07,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF0F172A),
                                ),
                              ),
                              const SizedBox(height: 16),
                              _buildQuickActionsGrid(context, l10n),
                              const SizedBox(height: 32),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    l10n.recentBookingsTitle,
                                    style: TextStyle(
                                      fontSize: screenWidth * 0.04,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF0F172A),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      context
                                          .read<BookingCubit>()
                                          .getAllBookings(page: 1, limit: 10);

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const AllBookingsPage(),
                                        ),
                                      );
                                    },
                                    child: Text(l10n.viewAllButton),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _buildRecentBookings(
                                screenWidth: screenWidth,
                                l10n: l10n,
                              ),
                              const SizedBox(height: 100),
                            ],
                          ),
                        ),
                      ),
                      bottomNavigationBar: _buildBottomNavBar(context, l10n),
                      floatingActionButton: FloatingActionButton(
                        onPressed: () {},
                        backgroundColor: Colors.blue,
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      floatingActionButtonLocation:
                          FloatingActionButtonLocation.centerDocked,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAvatar({required double radius}) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.blue.shade50,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: (user.image != null && user.image!.isNotEmpty)
            ? FutureBuilder<Map<String, String>>(
                future: AuthHelper.getAuthHeaders(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return _buildShimmerLoading();
                  }
                  return CachedNetworkImage(
                    imageUrl: "$BASE_URL/files/image/users/${user.image}",
                    width: 56,
                    height: 56,
                    httpHeaders: snapshot.data!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => _buildShimmerLoading(),
                    errorWidget: (context, url, error) =>
                        _buildImagePlaceholder(),
                  );
                },
              )
            : _buildImagePlaceholder(),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: 80,
      height: 80,
      color: Colors.grey[200],
      child: const Icon(Icons.broken_image, color: Colors.grey),
    );
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(width: 80, height: 80, color: Colors.white),
    );
  }

  Widget _buildStatsCards(AppLocalizations l10n) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        String total = state.dashboardData?.total?.toString() ?? '0';
        String pending = state.dashboardData?.pending?.toString() ?? '0';

        return Row(
          children: [
            Expanded(
              child: _buildStatCard(
                label: l10n.totalBookingsLabel,
                value: total,
                percentage: '',
                color: Colors.blue,
                icon: Icons.confirmation_number_outlined,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                label: l10n.pendingRepairsLabel,
                value: pending,
                percentage: '',
                color: Colors.white,
                textColor: const Color(0xFF0F172A),
                icon: Icons.directions_car_outlined,
                iconColor: Colors.blue,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard({
    required String label,
    required String value,
    required String percentage,
    required Color color,
    required IconData icon,
    Color textColor = Colors.white,
    Color? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (color != Colors.white)
            BoxShadow(
              color: color.withAlpha(76),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: iconColor ?? textColor.withAlpha(204)),
              if (percentage.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: textColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    percentage,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            label,
            style: TextStyle(color: textColor.withAlpha(178), fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid(BuildContext context, AppLocalizations l10n) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildActionCard(
          label: l10n.addServiceAction,
          icon: Icons.add_circle,
          iconColor: Colors.blue,
          bgColor: Colors.blue[50]!,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ManageServicesPage()),
          ),
        ),
        _buildActionCard(
          label: l10n.findUserAction,
          icon: Icons.person_search,
          iconColor: Colors.purple,
          bgColor: Colors.purple[50]!,
          onTap: () {
            context.read<UserCubit>().getAllUsers(page: 1, limit: 10);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ManageUserPage()),
            );
          },
        ),
        _buildActionCard(
          label: l10n.inventoryAction,
          icon: Icons.inventory_2,
          iconColor: Colors.orange,
          bgColor: Colors.orange[50]!,
          onTap: () {
            context.read<ItemCubit>().getAllItems();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ItemPage()),
            );
          },
        ),
        _buildActionCard(
          label: l10n.calendarAction,
          icon: Icons.calendar_month,
          iconColor: Colors.teal,
          bgColor: Colors.teal[50]!,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BookingsByDatePage(),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String label,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentBookings({
    required double screenWidth,
    required AppLocalizations l10n,
  }) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final bookings = state.dashboardData?.recentBookings ?? [];
        if (bookings.isEmpty) {
          if (state.failure != null) {
            return Center(
              child: Text(
                FailureMessage.mapFailureToMessage(state.failure!, l10n),
              ),
            );
          }
          return Center(child: Text(l10n.noRecentBookingsMessage));
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: bookings.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final booking = bookings[index];
            final vehicle = booking.vehicles?.isNotEmpty == true
                ? booking.vehicles![0]
                : null;
            final service = booking.services?.isNotEmpty == true
                ? booking.services![0]
                : null;

            return _buildBookingCard(
              title: vehicle != null
                  ? "${vehicle.brand} ${vehicle.model} (${vehicle.year})"
                  : l10n.unknownVehicle,
              subtitle: "Lic: ${vehicle?.registrationNumber ?? 'N/A'}",
              service: service?.name ?? "General Service",
              userName: booking.customer != null
                  ? "${booking.customer!.firstName ?? ''} ${booking.customer!.lastName ?? ''}"
                  : l10n.unknownCustomer,
              time: _formatDateTime(booking.createdAt),
              status: booking.status ?? "PENDING",
              statusColor: _getStatusColor(booking.status),
              screenWidth: screenWidth,
              l10n: l10n,
            );
          },
        );
      },
    );
  }

  String _formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return "N/A";
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return "${difference.inMinutes}m ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours}h ago";
    } else {
      return "${difference.inDays}d ago";
    }
  }

  Color _getStatusColor(String? status) {
    switch (status?.toUpperCase()) {
      case 'PENDING':
        return Colors.orange;
      case 'IN_PROGRESS':
        return Colors.blue;
      case 'COMPLETED':
        return Colors.green;
      case 'CANCELLED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildBookingCard({
    required String title,
    required String subtitle,
    required String service,
    required String userName,
    required String time,
    required String status,
    required Color statusColor,
    required double screenWidth,
    required AppLocalizations l10n,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.directions_car,
                  color: Colors.blue,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.045,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: screenWidth * 0.03,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withAlpha(25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: screenWidth * 0.025,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.opacity, color: Colors.grey[400], size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  service,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF475569),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 12,
                    child: Icon(Icons.person, size: 12),
                  ),
                  const SizedBox(width: 8),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: screenWidth * 0.4),
                    child: Text(
                      '$userName • $time',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    Text(
                      status == 'COMPLETED' ? 'View Report' : 'Manage',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Icon(Icons.chevron_right, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context, AppLocalizations l10n) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.grid_view_rounded, l10n.navHome, true),
            _buildNavItem(
              Icons.miscellaneous_services,
              l10n.navServices,
              false,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ManageServicesPage(),
                  ),
                );
              },
            ),
            const SizedBox(width: 40),
            _buildNavItem(
              Icons.calendar_month,
              l10n.navBookings,
              false,
              onTap: () {
                context.read<BookingCubit>().getAllBookings(page: 1, limit: 10);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AllBookingsPage(),
                  ),
                );
              },
            ),
            _buildNavItem(
              Icons.people,
              l10n.navUsers,
              false,
              onTap: () {
                context.read<UserCubit>().getAllUsers(page: 1, limit: 10);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ManageUserPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    bool isSelected, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Colors.blue : const Color(0xFF94A3B8)),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Colors.blue : const Color(0xFF94A3B8),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
