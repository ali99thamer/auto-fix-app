part of 'item_cubit.dart';

enum ItemStatus { initial, loading, loaded, error, actionSuccess }

class ItemState extends Equatable {
  final List<ItemEntity> items;
  final ItemStatus status;
  final Failure? failure;
  final String? successMessage;
  final int page; // الصفحة الحالية
  final bool hasReachedMax; // هل وصلنا لنهاية البيانات؟

  const ItemState({
    this.items = const [],
    this.status = ItemStatus.initial,
    this.failure,
    this.successMessage,
    this.page = 1,
    this.hasReachedMax = false,
  });

  ItemState copyWith({
    List<ItemEntity>? items,
    ItemStatus? status,
    Failure? failure,
    String? successMessage,
    int? page,
    bool? hasReachedMax,
  }) {
    return ItemState(
      items: items ?? this.items,
      status: status ?? this.status,
      failure: failure ?? this.failure,
      successMessage: successMessage,
      page: page ?? this.page,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [
    items,
    status,
    failure,
    successMessage,
    page,
    hasReachedMax,
  ];
}
