import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:car_fix_app/features/services/presentation/cubit/service_cubit.dart';
import 'package:car_fix_app/features/services/presentation/pages/add_edit_service_page.dart';
import 'package:car_fix_app/features/services/presentation/pages/deactivated_services_page.dart';
import 'package:car_fix_app/features/services/presentation/widgets/service_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums/message_type.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/widgets/dialog_message.dart';
import '../../../../l10n/app_localizations.dart'; // استيراد الترجمة
import '../widgets/service_item_shimmer.dart';

class ManageServicesPage extends StatelessWidget {
  const ManageServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ManageServicesView();
  }
}

class _ManageServicesView extends StatefulWidget {
  const _ManageServicesView();

  @override
  State<_ManageServicesView> createState() => _ManageServicesViewState();
}

class _ManageServicesViewState extends State<_ManageServicesView> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final serviceState = context.read<ServiceCubit>().state;
      if (serviceState is! ServicesLoaded) {
        context.read<ServiceCubit>().getAllServices();
      }
    });

    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    context.read<ServiceCubit>().search(_searchController.text);
  }

  void _onScroll() {
    final state = context.read<ServiceCubit>().state;

    if (state is ServicesLoaded &&
        state.selectedCategory == null &&
        _searchController.text.isEmpty &&
        !state.hasReachedMax) {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent * 0.9) {
        context.read<ServiceCubit>().getAllServices(isLoadMore: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<ServiceCubit>().state;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          l10n.manageServicesTitle,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'deactivated') {
                Navigator.of(context)
                    .push(
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<ServiceCubit>(),
                          child: const DeactivatedServicesPage(),
                        ),
                      ),
                    )
                    .then((_) => context.read<ServiceCubit>().getAllServices());
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'deactivated',
                child: Text(l10n.deactivatedServicesMenu),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(l10n),
          _buildCategoryFilters(state, l10n),
          if (state is ServicesLoaded && state.isFromCache)
            _buildCacheWarning(l10n),
          Expanded(child: _buildBody(state, l10n)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToEdit(context, null),
        label: Text(l10n.newServiceButton),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _buildBody(ServiceState state, AppLocalizations l10n) {
    return BlocConsumer<ServiceCubit, ServiceState>(
      listener: (context, state) {
        if (state is ServiceFailure) {
          showMessageDialog(
            context,
            message: FailureMessage.mapFailureToMessage(state.failure, l10n),
            type: MessageType.failure,
          );
        } else if (state is ServiceOperationSuccess) {
          showMessageDialog(
            context,
            message: state.message,
            type: MessageType.success,
          );
        }
      },
      buildWhen: (prev, curr) =>
          curr is ServicesLoaded ||
          curr is ServiceLoading ||
          curr is ServiceInitial,
      builder: (context, state) {
        if (state is ServiceLoading && state is! ServicesLoaded) {
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: 8,
            itemBuilder: (_, __) => const ServiceCardShimmer(),
          );
        }

        if (state is ServicesLoaded) {
          if (state.filteredServices.isEmpty) {
            return Center(child: Text(l10n.noServicesFound));
          }

          final services = state.filteredServices;

          return ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount:
                services.length +
                ((state.hasReachedMax ||
                        state.selectedCategory != null ||
                        _searchController.text.isNotEmpty)
                    ? 0
                    : 1),
            itemBuilder: (context, index) {
              if (index >= services.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final service = services[index];

              return ServiceListItem(
                key: ValueKey(service.name),
                service: service,
                onEdit: () => _navigateToEdit(context, service),
                onDelete: () => _showDeleteDialog(context, service.name, l10n),
              );
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: l10n.searchServicesHint,
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Widget _buildCategoryFilters(ServiceState state, AppLocalizations l10n) {
    ServiceType? selectedCategory = (state is ServicesLoaded)
        ? state.selectedCategory
        : null;

    return Container(
      height: 60,
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: ServiceType.values.length + 1,
        itemBuilder: (context, index) {
          final category = index == 0 ? null : ServiceType.values[index - 1];
          final isSelected = selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(
                index == 0 ? l10n.allCategory : category!.displayName,
              ),
              selected: isSelected,
              onSelected: (_) =>
                  context.read<ServiceCubit>().filterByCategory(category),
              selectedColor: Colors.blue,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCacheWarning(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      color: Colors.orange.withAlpha(25),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Text(
        l10n.offlineModeWarning,
        style: const TextStyle(color: Colors.orange, fontSize: 12),
      ),
    );
  }

  void _navigateToEdit(BuildContext context, Service? service) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<ServiceCubit>(),
          child: AddEditServicePage(service: service),
        ),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    String name,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteServiceDialogTitle),
        content: Text(l10n.deleteServiceDialogContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () {
              context.read<ServiceCubit>().deleteService(name);
              Navigator.pop(ctx);
            },
            child: Text(
              l10n.deleteButton,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

void showMessageDialog(
  BuildContext context, {
  required String message,
  required MessageType type,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => MessageDialog(message: message, type: type),
  );
}
