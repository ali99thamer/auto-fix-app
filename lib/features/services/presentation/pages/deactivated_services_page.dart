import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/widgets/failure_message.dart';
import 'package:car_fix_app/features/services/presentation/cubit/service_cubit.dart';
import 'package:car_fix_app/features/services/presentation/widgets/deactivated_service_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';

class DeactivatedServicesPage extends StatefulWidget {
  const DeactivatedServicesPage({super.key});

  @override
  State<DeactivatedServicesPage> createState() =>
      _DeactivatedServicesPageState();
}

class _DeactivatedServicesPageState extends State<DeactivatedServicesPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServiceCubit>().getDeactivatedServices();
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
    if (state is DeactivatedServicesLoaded && _searchController.text.isEmpty) {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent * 0.9) {
        context.read<ServiceCubit>().getDeactivatedServices(isLoadMore: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          l10n.deactivatedServicesTitle, // تم استخدام المفتاح المترجم
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          _buildSearchBar(l10n),
          Expanded(
            child: BlocBuilder<ServiceCubit, ServiceState>(
              buildWhen: (previous, current) {
                return current is DeactivatedServicesLoaded ||
                    current is ServiceLoading ||
                    current is ServiceInitial ||
                    current is ServiceFailure;
              },
              builder: (context, state) {
                if (state is ServiceFailure) {
                  FailureMessageWidget(
                    message: FailureMessage.mapFailureToMessage(
                      state.failure,
                      l10n,
                    ),
                  );
                }

                if (state is ServiceLoading &&
                    state is! DeactivatedServicesLoaded) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is DeactivatedServicesLoaded) {
                  final filteredServices = state.filteredServices;

                  if (filteredServices.isEmpty) {
                    return Center(child: Text(l10n.noDeactivatedServicesFound));
                  }

                  return ListView.builder(
                    key: const PageStorageKey('deactivated-services-list'),
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount:
                        filteredServices.length + (state.hasReachedMax ? 0 : 1),
                    itemBuilder: (context, index) {
                      if (index >= filteredServices.length) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      final service = filteredServices[index];
                      return DeactivatedServiceListItem(
                        key: ValueKey(service.name),
                        service: service,
                        onReactivate: () =>
                            _showReactivateConfirm(context, service.name, l10n),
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
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: l10n.searchDeactivatedServicesHint,
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }

  void _showReactivateConfirm(
    BuildContext context,
    String serviceName,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reactivateServiceTitle),
        content: Text(l10n.reactivateServiceConfirmation(serviceName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              context.read<ServiceCubit>().reactivateService(serviceName);
              Navigator.pop(ctx);
            },
            child: Text(
              l10n.reactivateButton,
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
