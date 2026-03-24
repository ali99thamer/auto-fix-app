import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/item_entity.dart';
import '../../domain/entities/serviceinventory_entity.dart';
import '../../domain/usecases/assign_to_service.dart';
import '../../domain/usecases/create_item.dart';
import '../../domain/usecases/delete_item.dart';
import '../../domain/usecases/get_all_items.dart';
import '../../domain/usecases/update_item.dart';

part 'item_state.dart';

class ItemCubit extends Cubit<ItemState> {
  final GetAllItemsUseCase getAllItemsUseCase;
  final AssignToServiceUseCase assignToServiceUseCase;
  final CreateItemUseCase createItemUseCase;
  final UpdateItemUseCase updateItemUseCase;
  final DeleteItemUseCase deleteItemUseCase;

  ItemCubit({
    required this.getAllItemsUseCase,
    required this.assignToServiceUseCase,
    required this.createItemUseCase,
    required this.updateItemUseCase,
    required this.deleteItemUseCase,
  }) : super(const ItemState());

  Future<void> getAllItems({bool isRefresh = false}) async {
    if (state.status == ItemStatus.loading && !isRefresh) return;
    if (state.hasReachedMax && !isRefresh) return;

    final int pageToFetch = isRefresh ? 1 : state.page;
    const int pageSize = 10;

    if (isRefresh) {
      emit(
        state.copyWith(
          status: ItemStatus.loading,
          items: [],
          page: 1,
          hasReachedMax: false,
        ),
      );
    } else {
      emit(state.copyWith(status: ItemStatus.loading));
    }

    final result = await getAllItemsUseCase(page: pageToFetch, limit: pageSize);

    result.fold(
      (failure) =>
          emit(state.copyWith(status: ItemStatus.error, failure: failure)),
      (newItems) {
        final bool reachedMax = newItems.length < pageSize;
        emit(
          state.copyWith(
            status: ItemStatus.loaded,
            items: isRefresh ? newItems : [...state.items, ...newItems],
            page: pageToFetch + 1,
            hasReachedMax: reachedMax,
          ),
        );
      },
    );
  }

  Future<void> addItem(ItemEntity item) async {
    emit(
      state.copyWith(
        status: ItemStatus.loading,
        failure: null,
        successMessage: null,
      ),
    );
    final result = await createItemUseCase(item);
    result.fold(
      (failure) =>
          emit(state.copyWith(status: ItemStatus.error, failure: failure)),
      (newItem) {
        final updatedList = List<ItemEntity>.from(state.items)..add(newItem);
        emit(
          state.copyWith(
            status: ItemStatus.actionSuccess,
            items: updatedList,
            successMessage: "تمت إضافة العنصر بنجاح",
          ),
        );
      },
    );
  }

  Future<void> updateItem(ItemEntity item) async {
    emit(state.copyWith(status: ItemStatus.loading));
    final result = await updateItemUseCase(item);
    result.fold(
      (failure) =>
          emit(state.copyWith(status: ItemStatus.error, failure: failure)),
      (updatedItem) {
        final updatedList = state.items
            .map((i) => i.id == updatedItem.id ? updatedItem : i)
            .toList();
        emit(
          state.copyWith(
            status: ItemStatus.actionSuccess,
            items: updatedList,
            successMessage: "تم تحديث البيانات بنجاح",
          ),
        );
      },
    );
  }

  Future<void> assignItemToService(ServiceInventoryEntity assignment) async {
    emit(state.copyWith(status: ItemStatus.loading));
    final result = await assignToServiceUseCase(assignment);
    result.fold(
      (failure) =>
          emit(state.copyWith(status: ItemStatus.error, failure: failure)),
      (_) => emit(
        state.copyWith(
          status: ItemStatus.actionSuccess,
          successMessage: "تم ربط العنصر بالخدمة بنجاح",
        ),
      ),
    );
  }

  // حذف عنصر
  Future<void> deleteItem(String itemId) async {
    // نحتفظ بنسخة احتياطية في حال فشل الحذف من السيرفر لنعيدها
    final List<ItemEntity> backupList = List.from(state.items);

    // تحديث القائمة محلياً فوراً (Optimistic UI)
    final updatedList = state.items.where((item) => item.id != itemId).toList();
    emit(state.copyWith(items: updatedList, status: ItemStatus.loading));

    final result = await deleteItemUseCase(itemId);

    result.fold(
      (failure) {
        // في حال الفشل، نعيد القائمة القديمة ونظهر خطأ
        emit(
          state.copyWith(
            items: backupList,
            status: ItemStatus.error,
            failure: failure,
          ),
        );
      },
      (_) {
        // في حال النجاح، نكتفي بالحالة الحالية أو نرسل رسالة نجاح
        emit(
          state.copyWith(
            status: ItemStatus.actionSuccess,
            successMessage: "تم حذف العنصر بنجاح",
          ),
        );
      },
    );
  }

  void resetStatus() {
    emit(
      state.copyWith(
        status: ItemStatus.loaded,
        failure: null,
        successMessage: null,
      ),
    );
  }
}
