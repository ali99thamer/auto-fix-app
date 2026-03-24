import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/inventory/presentation/pages/add_item_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums/message_type.dart';
import '../../../../core/widgets/dialog_message.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/item_cubit.dart';
import '../widgets/item_card_shimmer.dart';
import '../widgets/item_card_widget.dart';

class ItemPage extends StatefulWidget {
  const ItemPage({super.key});

  @override
  State<ItemPage> createState() => _ItemPageState();
}

class _ItemPageState extends State<ItemPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ItemCubit>().getAllItems(isRefresh: true);
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;
      if (maxScroll - currentScroll <= 200) {
        context.read<ItemCubit>().getAllItems();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.allItemsTitle), // كافة العناصر
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocListener<ItemCubit, ItemState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == ItemStatus.actionSuccess) {
            _showNotification(
              context,
              state.successMessage ?? l10n.operationSuccessful,
              MessageType.success,
            );
            context.read<ItemCubit>().resetStatus();
          } else if (state.status == ItemStatus.error &&
              state.items.isNotEmpty) {
            _showNotification(
              context,
              (state.failure != null)
                  ? FailureMessage.mapFailureToMessage(state.failure!, l10n)
                  : l10n.somethingWentWrong,
              MessageType.failure,
            );
            context.read<ItemCubit>().resetStatus();
          }
        },
        child: BlocBuilder<ItemCubit, ItemState>(
          builder: (context, state) {
            return _buildMainContent(context, state, l10n);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddItemPage()),
          );
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildMainContent(
    BuildContext context,
    ItemState state,
    AppLocalizations l10n,
  ) {
    if (state.status == ItemStatus.loading && state.items.isEmpty) {
      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) => const ItemCardShimmer(),
      );
    }

    if (state.status == ItemStatus.error && state.items.isEmpty) {
      return _buildErrorPlaceholder(
        FailureMessage.mapFailureToMessage(state.failure!, l10n),
        l10n,
      );
    }

    if (state.items.isNotEmpty) {
      return RefreshIndicator(
        onRefresh: () => context.read<ItemCubit>().getAllItems(isRefresh: true),
        child: ListView.separated(
          controller: _scrollController,
          padding: const EdgeInsets.all(16),
          itemCount: state.hasReachedMax
              ? state.items.length
              : state.items.length + 1,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index >= state.items.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: ItemCardShimmer(),
              );
            }

            final item = state.items[index];
            return Dismissible(
              key: Key(item.id.toString()),
              direction: DismissDirection.horizontal,
              confirmDismiss: (direction) async =>
                  await _showDeleteConfirmation(context, item.name ?? "", l10n),
              onDismissed: (direction) =>
                  context.read<ItemCubit>().deleteItem(item.id!),
              background: _buildSwipeBackground(
                Alignment.centerRight,
                Icons.delete_sweep,
              ),
              secondaryBackground: _buildSwipeBackground(
                Alignment.centerLeft,
                Icons.delete_forever,
              ),
              child: ItemCardWidget(item: item),
            );
          },
        ),
      );
    }

    // عرض "لا توجد عناصر" مترجم
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            l10n.noItemsInStock, // لا توجد عناصر في المخزن حالياً
            style: const TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildSwipeBackground(Alignment alignment, IconData icon) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.redAccent.withAlpha(230),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: Colors.white, size: 30),
    );
  }

  Future<bool?> _showDeleteConfirmation(
    BuildContext context,
    String itemName,
    AppLocalizations l10n,
  ) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmDeletionTitle), // تأكيد الحذف
        // استخدام الترجمة التي تدعم المتغيرات للرسالة
        content: Text(l10n.confirmDeletionContent(itemName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              l10n.deleteButton,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showNotification(
    BuildContext context,
    String message,
    MessageType type,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => MessageDialog(message: message, type: type),
    );
  }

  Widget _buildErrorPlaceholder(String? message, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, size: 60, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              message ?? l10n.connectionError,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
              textAlign: TextAlign.center,
            ), // حدث خطأ في الاتصال
            const SizedBox(height: 16),
            SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: () =>
                    context.read<ItemCubit>().getAllItems(isRefresh: true),
                child: Text(l10n.retryButton), // إعادة المحاولة
              ),
            ),
          ],
        ),
      ),
    );
  }
}
