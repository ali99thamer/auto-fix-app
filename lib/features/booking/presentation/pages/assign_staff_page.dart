import 'package:car_fix_app/core/enums/message_type.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/widgets/dialog_message.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart';
import 'package:car_fix_app/features/booking/presentation/widgets/staff_card.dart';
import 'package:car_fix_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../users/presentation/cubit/user_cubit.dart';
import '../../domain/entities/booking_entity.dart';
import '../cubit/booking_cubit.dart';
import '../widgets/booking_summary_card.dart';

class AssignStaffPage extends StatefulWidget {
  final Booking booking;

  const AssignStaffPage({super.key, required this.booking});

  @override
  State<AssignStaffPage> createState() => _AssignStaffPageState();
}

class _AssignStaffPageState extends State<AssignStaffPage> {
  @override
  void initState() {
    super.initState();
    // Reset selection state for a fresh assignment
    context.read<BookingCubit>().initAssignment();

    // Fetch technicians and engineers
    context.read<UserCubit>().getAllOrCustomersOrTechniciansOrEngineers(
      role: 'technician',
    );
    context.read<UserCubit>().getAllOrCustomersOrTechniciansOrEngineers(
      role: 'engineer',
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        return LoadingOverlay(
          isLoading: state.isAssigning,
          child: Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Color(0xFF0F172A),
                  size: 20,
                ),
              ),
              title: const Text(
                "Assign Staff",
                style: TextStyle(
                  color: Color(0xFF0F172A),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
            ),
            body: MultiBlocListener(
              listeners: [
                BlocListener<UserCubit, UserState>(
                  listener: (context, userState) {
                    if (userState is UserLoaded) {
                      context.read<BookingCubit>().setAvailableTechnicians(
                        userState.allUsers,
                      );
                    }
                  },
                ),
                BlocListener<BookingCubit, BookingState>(
                  listener: (context, bookingState) {
                    if (bookingState.successMessage != null) {
                      showDialog(
                        context: context,
                        builder: (_) => MessageDialog(
                          message: bookingState.successMessage!,
                          type: MessageType.success,
                        ),
                      );
                      context.read<BookingCubit>().clearStatus();
                    }
                    if (bookingState.failure != null) {
                      showDialog(
                        context: context,
                        builder: (_) => MessageDialog(
                          message: FailureMessage.mapFailureToMessage(
                            bookingState.failure!,
                            l10n,
                          ),
                          type: MessageType.failure,
                        ),
                      );
                      context.read<BookingCubit>().clearStatus();
                    }
                  },
                ),
              ],
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          BookingSummaryCard(booking: widget.booking),
                          const SizedBox(height: 24),
                          _SearchBar(l10n: l10n),
                          const SizedBox(height: 16),
                          _FilterChips(l10n: l10n),
                          const SizedBox(height: 24),
                          const Text(
                            "Available Staff",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _StaffList(l10n: l10n),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  _BottomActionSection(
                    bookingId: widget.booking.id!,
                    l10n: l10n,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SearchBar extends StatelessWidget {
  final AppLocalizations l10n;
  const _SearchBar({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        onChanged: (value) =>
            context.read<BookingCubit>().updateTechnicianSearchQuery(value),
        decoration: InputDecoration(
          hintText: l10n.searchPlaceholder,
          hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
          prefixIcon: const Icon(Icons.search, color: Color(0xFF94A3B8)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  final AppLocalizations l10n;
  const _FilterChips({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      buildWhen: (p, c) => p.staffRoleFilter != c.staffRoleFilter,
      builder: (context, state) {
        final filters = [
          {'label': l10n.statusAll, 'value': 'All'},
          {'label': l10n.roleTechnician, 'value': 'Technician'},
          {'label': l10n.roleEngineer, 'value': 'Engineer'},
        ];

        return SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final filter = filters[index];
              final isSelected = state.staffRoleFilter == filter['value'];

              return GestureDetector(
                onTap: () => context.read<BookingCubit>().updateStaffRoleFilter(
                  filter['value']!,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF3B82F6) : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF3B82F6)
                          : const Color(0xFFE2E8F0),
                    ),
                  ),
                  child: Text(
                    filter['label']!,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF64748B),
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _StaffList extends StatelessWidget {
  final AppLocalizations l10n;
  const _StaffList({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final staff = state.filteredStaff;
        if (staff.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Text(l10n.noUsersFound),
            ),
          );
        }

        return Column(
          children: staff.map((user) {
            final isSelected =
                state.selectedTechnicians.any((t) => t.email == user.email) ||
                state.selectedEngineer?.email == user.email;
            return StaffCard(
              staffMember: user,
              isSelected: isSelected,
              onTap: () {
                if (user.role?.value == 'ENGINEER') {
                  context.read<BookingCubit>().toggleEngineerSelection(user);
                } else {
                  context.read<BookingCubit>().toggleTechnicianSelection(user);
                }
              },
            );
          }).toList(),
        );
      },
    );
  }
}

class _BottomActionSection extends StatelessWidget {
  final int bookingId;
  final AppLocalizations l10n;

  const _BottomActionSection({required this.bookingId, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final selectedStaffNames = [
          if (state.selectedEngineer != null)
            "${state.selectedEngineer!.firstName} (Eng)",
          ...state.selectedTechnicians.map((t) => t.firstName ?? ""),
        ].join(", ");

        final canAssign =
            state.selectedEngineer != null &&
            state.selectedTechnicians.isNotEmpty &&
            state.selectedScheduleTime != null;

        return Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(5),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Schedule Time Selection Row
              _SummaryRow(
                label: l10n.timeLabel,
                value: state.selectedScheduleTime != null
                    ? state.selectedScheduleTime!.toString().substring(0, 16)
                    : "Pick Time",
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 30)),
                  );
                  if (date != null) {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (time != null) {
                      context.read<BookingCubit>().selectScheduleTime(
                        DateTime(
                          date.year,
                          date.month,
                          date.day,
                          time.hour,
                          time.minute,
                        ),
                      );
                    }
                  }
                },
              ),
              const Divider(height: 24),
              // Selected Staff Display Row with Overflow Fix
              Row(
                children: [
                  const Text(
                    "Selected Staff:",
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      selectedStaffNames.isEmpty
                          ? l10n.noneLabel
                          : selectedStaffNames,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: !canAssign || state.isAssigning
                      ? null
                      : () {
                          context.read<BookingCubit>().assignStaff(
                            bookingId: bookingId,
                            engineerEmail: state.selectedEngineer!.email,
                            technicianEmails: state.selectedTechnicians
                                .map((u) => u.email)
                                .toList(),
                            scheduleTime: state.selectedScheduleTime!
                                .toIso8601String(),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B82F6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Confirm Assignment",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.check_circle,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _SummaryRow({required this.label, required this.value, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              if (onTap != null)
                const Icon(Icons.chevron_right, size: 16, color: Colors.blue),
            ],
          ),
        ],
      ),
    );
  }
}
