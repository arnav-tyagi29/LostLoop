/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:my_app_server/src/generated/protocol.dart' as _iswgs2ju;
import 'package:serverpod/serverpod.dart' as _is;
import '../reports/report_kind.dart' as _iu065e91;
import '../reports/report_status.dart' as _i5iav6pq;

abstract class ItemReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ItemReport._({
    this.id,
    this.ownerId,
    required this.kind,
    required this.title,
    required this.description,
    required this.category,
    this.color,
    this.locationLabel,
    this.occurredAt,
    this.photoPath,
    this.proofDetail,
    this.verificationData,
    this.reservedClaimId,
    bool? isDemo,
    required this.status,
    DateTime? createdAt,
    this.aiAttributes,
    this.embedding,
  }) : isDemo = isDemo ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ItemReport({
    int? id,
    _is.UuidValue? ownerId,
    required _iu065e91.ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt,
    String? photoPath,
    String? proofDetail,
    String? verificationData,
    int? reservedClaimId,
    bool? isDemo,
    required _i5iav6pq.ReportStatus status,
    DateTime? createdAt,
    Map<String, String>? aiAttributes,
    List<double>? embedding,
  }) = _ItemReportImpl;

  factory ItemReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItemReport(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['ownerId']),
      kind: _iu065e91.ReportKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      color: jsonSerialization['color'] as String?,
      locationLabel: jsonSerialization['locationLabel'] as String?,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['occurredAt']),
      photoPath: jsonSerialization['photoPath'] as String?,
      proofDetail: jsonSerialization['proofDetail'] as String?,
      verificationData: jsonSerialization['verificationData'] as String?,
      reservedClaimId: jsonSerialization['reservedClaimId'] as int?,
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      status: _i5iav6pq.ReportStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      aiAttributes: jsonSerialization['aiAttributes'] == null
          ? null
          : _iswgs2ju.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['aiAttributes'],
            ),
      embedding: jsonSerialization['embedding'] == null
          ? null
          : _iswgs2ju.Protocol().deserialize<List<double>>(
              jsonSerialization['embedding'],
            ),
    );
  }

  static final t = ItemReportTable();

  static const db = ItemReportRepository._();

  @override
  int? id;

  _is.UuidValue? ownerId;

  _iu065e91.ReportKind kind;

  String title;

  String description;

  String category;

  String? color;

  String? locationLabel;

  DateTime? occurredAt;

  String? photoPath;

  String? proofDetail;

  String? verificationData;

  int? reservedClaimId;

  bool isDemo;

  _i5iav6pq.ReportStatus status;

  DateTime createdAt;

  Map<String, String>? aiAttributes;

  List<double>? embedding;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ItemReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ItemReport copyWith({
    int? id,
    _is.UuidValue? ownerId = const _is.$UndefinedUuidValue(),
    _iu065e91.ReportKind? kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt = const _is.$UndefinedDateTime(),
    String? photoPath,
    String? proofDetail,
    String? verificationData,
    int? reservedClaimId,
    bool? isDemo,
    _i5iav6pq.ReportStatus? status,
    DateTime? createdAt,
    Map<String, String>? aiAttributes =
        const _is.$UndefinedMap<String, String>(),
    List<double>? embedding = const _is.$UndefinedList<double>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ItemReport',
      if (id != null) 'id': id,
      if (ownerId != null) 'ownerId': ownerId?.toJson(),
      'kind': kind.toJson(),
      'title': title,
      'description': description,
      'category': category,
      if (color != null) 'color': color,
      if (locationLabel != null) 'locationLabel': locationLabel,
      if (occurredAt != null) 'occurredAt': occurredAt?.toJson(),
      if (photoPath != null) 'photoPath': photoPath,
      if (proofDetail != null) 'proofDetail': proofDetail,
      if (verificationData != null) 'verificationData': verificationData,
      if (reservedClaimId != null) 'reservedClaimId': reservedClaimId,
      'isDemo': isDemo,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (aiAttributes != null) 'aiAttributes': aiAttributes?.toJson(),
      if (embedding != null) 'embedding': embedding?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ItemReport',
      if (id != null) 'id': id,
      'kind': kind.toJson(),
      'title': title,
      'description': description,
      'category': category,
      if (color != null) 'color': color,
      if (locationLabel != null) 'locationLabel': locationLabel,
      if (occurredAt != null) 'occurredAt': occurredAt?.toJson(),
      'isDemo': isDemo,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static ItemReportInclude include() {
    return ItemReportInclude._();
  }

  static ItemReportIncludeList includeList({
    _is.WhereExpressionBuilder<ItemReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItemReportTable>? orderBy,
    _is.OrderByListBuilder<ItemReportTable>? orderByList,
    ItemReportInclude? include,
  }) {
    return ItemReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ItemReport.t),
      orderByList: orderByList?.call(ItemReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemReportImpl extends ItemReport {
  _ItemReportImpl({
    int? id,
    _is.UuidValue? ownerId,
    required _iu065e91.ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt,
    String? photoPath,
    String? proofDetail,
    String? verificationData,
    int? reservedClaimId,
    bool? isDemo,
    required _i5iav6pq.ReportStatus status,
    DateTime? createdAt,
    Map<String, String>? aiAttributes,
    List<double>? embedding,
  }) : super._(
         id: id,
         ownerId: ownerId,
         kind: kind,
         title: title,
         description: description,
         category: category,
         color: color,
         locationLabel: locationLabel,
         occurredAt: occurredAt,
         photoPath: photoPath,
         proofDetail: proofDetail,
         verificationData: verificationData,
         reservedClaimId: reservedClaimId,
         isDemo: isDemo,
         status: status,
         createdAt: createdAt,
         aiAttributes: aiAttributes,
         embedding: embedding,
       );

  /// Returns a shallow copy of this [ItemReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ItemReport copyWith({
    Object? id = _Undefined,
    _is.UuidValue? ownerId = const _is.$UndefinedUuidValue(),
    _iu065e91.ReportKind? kind,
    String? title,
    String? description,
    String? category,
    Object? color = _Undefined,
    Object? locationLabel = _Undefined,
    DateTime? occurredAt = const _is.$UndefinedDateTime(),
    Object? photoPath = _Undefined,
    Object? proofDetail = _Undefined,
    Object? verificationData = _Undefined,
    Object? reservedClaimId = _Undefined,
    bool? isDemo,
    _i5iav6pq.ReportStatus? status,
    DateTime? createdAt,
    Map<String, String>? aiAttributes =
        const _is.$UndefinedMap<String, String>(),
    List<double>? embedding = const _is.$UndefinedList<double>(),
  }) {
    return ItemReport(
      id: id is int? ? id : this.id,
      ownerId: ownerId is _is.UndefinedSentinel ? this.ownerId : ownerId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      color: color is String? ? color : this.color,
      locationLabel: locationLabel is String?
          ? locationLabel
          : this.locationLabel,
      occurredAt: occurredAt is _is.UndefinedSentinel
          ? this.occurredAt
          : occurredAt,
      photoPath: photoPath is String? ? photoPath : this.photoPath,
      proofDetail: proofDetail is String? ? proofDetail : this.proofDetail,
      verificationData: verificationData is String?
          ? verificationData
          : this.verificationData,
      reservedClaimId: reservedClaimId is int?
          ? reservedClaimId
          : this.reservedClaimId,
      isDemo: isDemo ?? this.isDemo,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      aiAttributes: aiAttributes is _is.UndefinedSentinel
          ? this.aiAttributes?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            )
          : aiAttributes,
      embedding: embedding is _is.UndefinedSentinel
          ? this.embedding?.map((e0) => e0).toList()
          : embedding,
    );
  }
}

class ItemReportUpdateTable extends _is.UpdateTable<ItemReportTable> {
  ItemReportUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.ownerId,
        value,
      );

  _is.ColumnValue<_iu065e91.ReportKind, _iu065e91.ReportKind> kind(
    _iu065e91.ReportKind value,
  ) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> color(String? value) => _is.ColumnValue(
    table.color,
    value,
  );

  _is.ColumnValue<String, String> locationLabel(String? value) =>
      _is.ColumnValue(
        table.locationLabel,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> occurredAt(DateTime? value) =>
      _is.ColumnValue(
        table.occurredAt,
        value,
      );

  _is.ColumnValue<String, String> photoPath(String? value) => _is.ColumnValue(
    table.photoPath,
    value,
  );

  _is.ColumnValue<String, String> proofDetail(String? value) => _is.ColumnValue(
    table.proofDetail,
    value,
  );

  _is.ColumnValue<String, String> verificationData(String? value) =>
      _is.ColumnValue(
        table.verificationData,
        value,
      );

  _is.ColumnValue<int, int> reservedClaimId(int? value) => _is.ColumnValue(
    table.reservedClaimId,
    value,
  );

  _is.ColumnValue<bool, bool> isDemo(bool value) => _is.ColumnValue(
    table.isDemo,
    value,
  );

  _is.ColumnValue<_i5iav6pq.ReportStatus, _i5iav6pq.ReportStatus> status(
    _i5iav6pq.ReportStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<Map<String, String>, Map<String, String>> aiAttributes(
    Map<String, String>? value,
  ) => _is.ColumnValue(
    table.aiAttributes,
    value,
  );

  _is.ColumnValue<List<double>, List<double>> embedding(List<double>? value) =>
      _is.ColumnValue(
        table.embedding,
        value,
      );
}

class ItemReportTable extends _is.Table<int?> {
  ItemReportTable({super.tableRelation}) : super(tableName: 'item_report') {
    updateTable = ItemReportUpdateTable(this);
    ownerId = _is.ColumnUuid(
      'ownerId',
      this,
    );
    kind = _is.ColumnEnum(
      'kind',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    color = _is.ColumnString(
      'color',
      this,
    );
    locationLabel = _is.ColumnString(
      'locationLabel',
      this,
    );
    occurredAt = _is.ColumnDateTime(
      'occurredAt',
      this,
    );
    photoPath = _is.ColumnString(
      'photoPath',
      this,
    );
    proofDetail = _is.ColumnString(
      'proofDetail',
      this,
    );
    verificationData = _is.ColumnString(
      'verificationData',
      this,
    );
    reservedClaimId = _is.ColumnInt(
      'reservedClaimId',
      this,
    );
    isDemo = _is.ColumnBool(
      'isDemo',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    aiAttributes = _is.ColumnSerializable<Map<String, String>>(
      'aiAttributes',
      this,
    );
    embedding = _is.ColumnSerializable<List<double>>(
      'embedding',
      this,
    );
  }

  late final ItemReportUpdateTable updateTable;

  late final _is.ColumnUuid ownerId;

  late final _is.ColumnEnum<_iu065e91.ReportKind> kind;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString category;

  late final _is.ColumnString color;

  late final _is.ColumnString locationLabel;

  late final _is.ColumnDateTime occurredAt;

  late final _is.ColumnString photoPath;

  late final _is.ColumnString proofDetail;

  late final _is.ColumnString verificationData;

  late final _is.ColumnInt reservedClaimId;

  late final _is.ColumnBool isDemo;

  late final _is.ColumnEnum<_i5iav6pq.ReportStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnSerializable<Map<String, String>> aiAttributes;

  late final _is.ColumnSerializable<List<double>> embedding;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    kind,
    title,
    description,
    category,
    color,
    locationLabel,
    occurredAt,
    photoPath,
    proofDetail,
    verificationData,
    reservedClaimId,
    isDemo,
    status,
    createdAt,
    aiAttributes,
    embedding,
  ];
}

class ItemReportInclude extends _is.IncludeObject {
  ItemReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ItemReport.t;
}

class ItemReportIncludeList extends _is.IncludeList {
  ItemReportIncludeList._({
    _is.WhereExpressionBuilder<ItemReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ItemReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ItemReport.t;
}

class ItemReportRepository {
  const ItemReportRepository._();

  /// Returns a list of [ItemReport]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ItemReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItemReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItemReportTable>? orderBy,
    _is.OrderByListBuilder<ItemReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ItemReport>(
      where: where?.call(ItemReport.t),
      orderBy: orderBy?.call(ItemReport.t),
      orderByList: orderByList?.call(ItemReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ItemReport]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ItemReport.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ItemReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItemReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItemReportTable>? orderBy,
    _is.OrderByListBuilder<ItemReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ItemReport>(
      where: where?.call(ItemReport.t),
      orderBy: orderBy?.call(ItemReport.t),
      orderByList: orderByList?.call(ItemReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ItemReport] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ItemReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItemReportTable>? where,
    int? offset,
    _is.OrderByBuilder<ItemReportTable>? orderBy,
    _is.OrderByListBuilder<ItemReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ItemReport>(
      where: where?.call(ItemReport.t),
      orderBy: orderBy?.call(ItemReport.t),
      orderByList: orderByList?.call(ItemReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ItemReport] by its [id] or null if no such row exists.
  Future<ItemReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ItemReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ItemReport]s in the list and returns the inserted rows.
  ///
  /// The returned [ItemReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ItemReport>> insert(
    _is.DatabaseSession session,
    List<ItemReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ItemReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ItemReport] and returns the inserted row.
  ///
  /// The returned [ItemReport] will have its `id` field set.
  Future<ItemReport> insertRow(
    _is.DatabaseSession session,
    ItemReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ItemReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ItemReport]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ItemReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ItemReport>> upsert(
    _is.DatabaseSession session,
    List<ItemReport> rows, {
    required _is.ColumnSelections<ItemReportTable> conflictColumns,
    _is.ColumnSelections<ItemReportTable>? updateColumns,
    _is.WhereExpressionBuilder<ItemReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ItemReport>(
      rows,
      conflictColumns: conflictColumns(ItemReport.t),
      updateColumns: updateColumns?.call(ItemReport.t),
      updateWhere: updateWhere?.call(ItemReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ItemReport] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ItemReport] will have its `id` field set.
  Future<ItemReport?> upsertRow(
    _is.DatabaseSession session,
    ItemReport row, {
    required _is.ColumnSelections<ItemReportTable> conflictColumns,
    _is.ColumnSelections<ItemReportTable>? updateColumns,
    _is.WhereExpressionBuilder<ItemReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ItemReport>(
      row,
      conflictColumns: conflictColumns(ItemReport.t),
      updateColumns: updateColumns?.call(ItemReport.t),
      updateWhere: updateWhere?.call(ItemReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [ItemReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ItemReport>> update(
    _is.DatabaseSession session,
    List<ItemReport> rows, {
    _is.ColumnSelections<ItemReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ItemReport>(
      rows,
      columns: columns?.call(ItemReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ItemReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ItemReport> updateRow(
    _is.DatabaseSession session,
    ItemReport row, {
    _is.ColumnSelections<ItemReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ItemReport>(
      row,
      columns: columns?.call(ItemReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ItemReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ItemReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ItemReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ItemReport>(
      id,
      columnValues: columnValues(ItemReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ItemReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ItemReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ItemReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ItemReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItemReportTable>? orderBy,
    _is.OrderByListBuilder<ItemReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ItemReport>(
      columnValues: columnValues(ItemReport.t.updateTable),
      where: where(ItemReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ItemReport.t),
      orderByList: orderByList?.call(ItemReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ItemReport]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ItemReport>> delete(
    _is.DatabaseSession session,
    List<ItemReport> rows, {
    _is.OrderByBuilder<ItemReportTable>? orderBy,
    _is.OrderByListBuilder<ItemReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ItemReport>(
      rows,
      orderBy: orderBy?.call(ItemReport.t),
      orderByList: orderByList?.call(ItemReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ItemReport].
  Future<ItemReport> deleteRow(
    _is.DatabaseSession session,
    ItemReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ItemReport>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ItemReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ItemReportTable> where,
    _is.OrderByBuilder<ItemReportTable>? orderBy,
    _is.OrderByListBuilder<ItemReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ItemReport>(
      where: where(ItemReport.t),
      orderBy: orderBy?.call(ItemReport.t),
      orderByList: orderByList?.call(ItemReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItemReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ItemReport>(
      where: where?.call(ItemReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ItemReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ItemReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ItemReport>(
      where: where(ItemReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
