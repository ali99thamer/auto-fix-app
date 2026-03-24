// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_local_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDashboardLocalCollection on Isar {
  IsarCollection<DashboardLocal> get dashboardLocals => this.collection();
}

const DashboardLocalSchema = CollectionSchema(
  name: r'DashboardLocal',
  id: 7985840613772203549,
  properties: {
    r'cancelled': PropertySchema(
      id: 0,
      name: r'cancelled',
      type: IsarType.long,
    ),
    r'completed': PropertySchema(
      id: 1,
      name: r'completed',
      type: IsarType.long,
    ),
    r'inProgress': PropertySchema(
      id: 2,
      name: r'inProgress',
      type: IsarType.long,
    ),
    r'pending': PropertySchema(id: 3, name: r'pending', type: IsarType.long),
    r'total': PropertySchema(id: 4, name: r'total', type: IsarType.long),
  },

  estimateSize: _dashboardLocalEstimateSize,
  serialize: _dashboardLocalSerialize,
  deserialize: _dashboardLocalDeserialize,
  deserializeProp: _dashboardLocalDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {
    r'recentBookings': LinkSchema(
      id: 4530260209552083814,
      name: r'recentBookings',
      target: r'BookingLocal',
      single: false,
    ),
  },
  embeddedSchemas: {},

  getId: _dashboardLocalGetId,
  getLinks: _dashboardLocalGetLinks,
  attach: _dashboardLocalAttach,
  version: '3.3.0',
);

int _dashboardLocalEstimateSize(
  DashboardLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _dashboardLocalSerialize(
  DashboardLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.cancelled);
  writer.writeLong(offsets[1], object.completed);
  writer.writeLong(offsets[2], object.inProgress);
  writer.writeLong(offsets[3], object.pending);
  writer.writeLong(offsets[4], object.total);
}

DashboardLocal _dashboardLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DashboardLocal();
  object.cancelled = reader.readLongOrNull(offsets[0]);
  object.completed = reader.readLongOrNull(offsets[1]);
  object.id = id;
  object.inProgress = reader.readLongOrNull(offsets[2]);
  object.pending = reader.readLongOrNull(offsets[3]);
  object.total = reader.readLongOrNull(offsets[4]);
  return object;
}

P _dashboardLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _dashboardLocalGetId(DashboardLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _dashboardLocalGetLinks(DashboardLocal object) {
  return [object.recentBookings];
}

void _dashboardLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  DashboardLocal object,
) {
  object.id = id;
  object.recentBookings.attach(
    col,
    col.isar.collection<BookingLocal>(),
    r'recentBookings',
    id,
  );
}

extension DashboardLocalQueryWhereSort
    on QueryBuilder<DashboardLocal, DashboardLocal, QWhere> {
  QueryBuilder<DashboardLocal, DashboardLocal, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DashboardLocalQueryWhere
    on QueryBuilder<DashboardLocal, DashboardLocal, QWhereClause> {
  QueryBuilder<DashboardLocal, DashboardLocal, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension DashboardLocalQueryFilter
    on QueryBuilder<DashboardLocal, DashboardLocal, QFilterCondition> {
  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  cancelledIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'cancelled'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  cancelledIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'cancelled'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  cancelledEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'cancelled', value: value),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  cancelledGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'cancelled',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  cancelledLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'cancelled',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  cancelledBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'cancelled',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  completedIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'completed'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  completedIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'completed'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  completedEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'completed', value: value),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  completedGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'completed',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  completedLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'completed',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  completedBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'completed',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  inProgressIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'inProgress'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  inProgressIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'inProgress'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  inProgressEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'inProgress', value: value),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  inProgressGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'inProgress',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  inProgressLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'inProgress',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  inProgressBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'inProgress',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  pendingIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'pending'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  pendingIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'pending'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  pendingEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'pending', value: value),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  pendingGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'pending',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  pendingLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'pending',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  pendingBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'pending',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  totalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'total'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  totalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'total'),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  totalEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'total', value: value),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  totalGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'total',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  totalLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'total',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  totalBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'total',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension DashboardLocalQueryObject
    on QueryBuilder<DashboardLocal, DashboardLocal, QFilterCondition> {}

extension DashboardLocalQueryLinks
    on QueryBuilder<DashboardLocal, DashboardLocal, QFilterCondition> {
  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  recentBookings(FilterQuery<BookingLocal> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'recentBookings');
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  recentBookingsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'recentBookings', length, true, length, true);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  recentBookingsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'recentBookings', 0, true, 0, true);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  recentBookingsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'recentBookings', 0, false, 999999, true);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  recentBookingsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'recentBookings', 0, true, length, include);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  recentBookingsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'recentBookings', length, include, 999999, true);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterFilterCondition>
  recentBookingsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
        r'recentBookings',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension DashboardLocalQuerySortBy
    on QueryBuilder<DashboardLocal, DashboardLocal, QSortBy> {
  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> sortByCancelled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelled', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  sortByCancelledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelled', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> sortByCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completed', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  sortByCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completed', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  sortByInProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inProgress', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  sortByInProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inProgress', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> sortByPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pending', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  sortByPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pending', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> sortByTotal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> sortByTotalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.desc);
    });
  }
}

extension DashboardLocalQuerySortThenBy
    on QueryBuilder<DashboardLocal, DashboardLocal, QSortThenBy> {
  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> thenByCancelled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelled', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  thenByCancelledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelled', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> thenByCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completed', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  thenByCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completed', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  thenByInProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inProgress', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  thenByInProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inProgress', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> thenByPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pending', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy>
  thenByPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pending', Sort.desc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> thenByTotal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.asc);
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QAfterSortBy> thenByTotalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.desc);
    });
  }
}

extension DashboardLocalQueryWhereDistinct
    on QueryBuilder<DashboardLocal, DashboardLocal, QDistinct> {
  QueryBuilder<DashboardLocal, DashboardLocal, QDistinct>
  distinctByCancelled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cancelled');
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QDistinct>
  distinctByCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completed');
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QDistinct>
  distinctByInProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'inProgress');
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QDistinct> distinctByPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pending');
    });
  }

  QueryBuilder<DashboardLocal, DashboardLocal, QDistinct> distinctByTotal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'total');
    });
  }
}

extension DashboardLocalQueryProperty
    on QueryBuilder<DashboardLocal, DashboardLocal, QQueryProperty> {
  QueryBuilder<DashboardLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DashboardLocal, int?, QQueryOperations> cancelledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cancelled');
    });
  }

  QueryBuilder<DashboardLocal, int?, QQueryOperations> completedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completed');
    });
  }

  QueryBuilder<DashboardLocal, int?, QQueryOperations> inProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'inProgress');
    });
  }

  QueryBuilder<DashboardLocal, int?, QQueryOperations> pendingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pending');
    });
  }

  QueryBuilder<DashboardLocal, int?, QQueryOperations> totalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'total');
    });
  }
}
