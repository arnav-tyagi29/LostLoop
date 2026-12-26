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
import 'package:serverpod/serverpod.dart' as _is;
import '../reports/ownership_status.dart' as _ips2dblt;

abstract class OwnershipClaim
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  OwnershipClaim._({
    this.id,
    required this.reportId,
    required this.claimantId,
    this.relatedLostReportId,
    required this.answers,
    this.explanation,
    this.evidence,
    required this.status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    this.reviewNotes,
    this.requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : verifiedCharacteristics = verifiedCharacteristics ?? false,
       verifiedEvidence = verifiedEvidence ?? false,
       flagged = flagged ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory OwnershipClaim({
    int? id,
    required int reportId,
    required _is.UuidValue claimantId,
    int? relatedLostReportId,
    required String answers,
    String? explanation,
    String? evidence,
    required _ips2dblt.OwnershipStatus status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    String? reviewNotes,
    String? requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _OwnershipClaimImpl;

  factory OwnershipClaim.fromJson(Map<String, dynamic> jsonSerialization) {
    return OwnershipClaim(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      claimantId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['claimantId'],
      ),
      relatedLostReportId: jsonSerialization['relatedLostReportId'] as int?,
      answers: jsonSerialization['answers'] as String,
      explanation: jsonSerialization['explanation'] as String?,
      evidence: jsonSerialization['evidence'] as String?,
      status: _ips2dblt.OwnershipStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      verifiedCharacteristics:
          jsonSerialization['verifiedCharacteristics'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['verifiedCharacteristics'],
            ),
      verifiedEvidence: jsonSerialization['verifiedEvidence'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['verifiedEvidence'],
            ),
      flagged: jsonSerialization['flagged'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['flagged']),
      reviewNotes: jsonSerialization['reviewNotes'] as String?,
      requestMessage: jsonSerialization['requestMessage'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = OwnershipClaimTable();

  static const db = OwnershipClaimRepository._();

  @override
  int? id;

  int reportId;

  _is.UuidValue claimantId;

  int? relatedLostReportId;

  String answers;

  String? explanation;

  String? evidence;

  _ips2dblt.OwnershipStatus status;

  bool verifiedCharacteristics;

  bool verifiedEvidence;

  bool flagged;

  String? reviewNotes;

  String? requestMessage;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OwnershipClaim]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OwnershipClaim copyWith({
    int? id,
    int? reportId,
    _is.UuidValue? claimantId,
    int? relatedLostReportId,
    String? answers,
    String? explanation,
    String? evidence,
    _ips2dblt.OwnershipStatus? status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    String? reviewNotes,
    String? requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OwnershipClaim',
      if (id != null) 'id': id,
      'reportId': reportId,
      'claimantId': claimantId.toJson(),
      if (relatedLostReportId != null)
        'relatedLostReportId': relatedLostReportId,
      'answers': answers,
      if (explanation != null) 'explanation': explanation,
      if (evidence != null) 'evidence': evidence,
      'status': status.toJson(),
      'verifiedCharacteristics': verifiedCharacteristics,
      'verifiedEvidence': verifiedEvidence,
      'flagged': flagged,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (requestMessage != null) 'requestMessage': requestMessage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OwnershipClaim',
      if (id != null) 'id': id,
      'reportId': reportId,
      'claimantId': claimantId.toJson(),
      if (relatedLostReportId != null)
        'relatedLostReportId': relatedLostReportId,
      'answers': answers,
      if (explanation != null) 'explanation': explanation,
      if (evidence != null) 'evidence': evidence,
      'status': status.toJson(),
      'verifiedCharacteristics': verifiedCharacteristics,
      'verifiedEvidence': verifiedEvidence,
      'flagged': flagged,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (requestMessage != null) 'requestMessage': requestMessage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static OwnershipClaimInclude include() {
    return OwnershipClaimInclude._();
  }

  static OwnershipClaimIncludeList includeList({
    _is.WhereExpressionBuilder<OwnershipClaimTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OwnershipClaimTable>? orderBy,
    _is.OrderByListBuilder<OwnershipClaimTable>? orderByList,
    OwnershipClaimInclude? include,
  }) {
    return OwnershipClaimIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OwnershipClaim.t),
      orderByList: orderByList?.call(OwnershipClaim.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OwnershipClaimImpl extends OwnershipClaim {
  _OwnershipClaimImpl({
    int? id,
    required int reportId,
    required _is.UuidValue claimantId,
    int? relatedLostReportId,
    required String answers,
    String? explanation,
    String? evidence,
    required _ips2dblt.OwnershipStatus status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    String? reviewNotes,
    String? requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         reportId: reportId,
         claimantId: claimantId,
         relatedLostReportId: relatedLostReportId,
         answers: answers,
         explanation: explanation,
         evidence: evidence,
         status: status,
         verifiedCharacteristics: verifiedCharacteristics,
         verifiedEvidence: verifiedEvidence,
         flagged: flagged,
         reviewNotes: reviewNotes,
         requestMessage: requestMessage,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OwnershipClaim]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OwnershipClaim copyWith({
    Object? id = _Undefined,
    int? reportId,
    _is.UuidValue? claimantId,
    Object? relatedLostReportId = _Undefined,
    String? answers,
    Object? explanation = _Undefined,
    Object? evidence = _Undefined,
    _ips2dblt.OwnershipStatus? status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    Object? reviewNotes = _Undefined,
    Object? requestMessage = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OwnershipClaim(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      claimantId: claimantId ?? this.claimantId,
      relatedLostReportId: relatedLostReportId is int?
          ? relatedLostReportId
          : this.relatedLostReportId,
      answers: answers ?? this.answers,
      explanation: explanation is String? ? explanation : this.explanation,
      evidence: evidence is String? ? evidence : this.evidence,
      status: status ?? this.status,
      verifiedCharacteristics:
          verifiedCharacteristics ?? this.verifiedCharacteristics,
      verifiedEvidence: verifiedEvidence ?? this.verifiedEvidence,
      flagged: flagged ?? this.flagged,
      reviewNotes: reviewNotes is String? ? reviewNotes : this.reviewNotes,
      requestMessage: requestMessage is String?
          ? requestMessage
          : this.requestMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class OwnershipClaimUpdateTable extends _is.UpdateTable<OwnershipClaimTable> {
  OwnershipClaimUpdateTable(super.table);

  _is.ColumnValue<int, int> reportId(int value) => _is.ColumnValue(
    table.reportId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> claimantId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.claimantId,
    value,
  );

  _is.ColumnValue<int, int> relatedLostReportId(int? value) => _is.ColumnValue(
    table.relatedLostReportId,
    value,
  );

  _is.ColumnValue<String, String> answers(String value) => _is.ColumnValue(
    table.answers,
    value,
  );

  _is.ColumnValue<String, String> explanation(String? value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<String, String> evidence(String? value) => _is.ColumnValue(
    table.evidence,
    value,
  );

  _is.ColumnValue<_ips2dblt.OwnershipStatus, _ips2dblt.OwnershipStatus> status(
    _ips2dblt.OwnershipStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> verifiedCharacteristics(bool value) =>
      _is.ColumnValue(
        table.verifiedCharacteristics,
        value,
      );

  _is.ColumnValue<bool, bool> verifiedEvidence(bool value) => _is.ColumnValue(
    table.verifiedEvidence,
    value,
  );

  _is.ColumnValue<bool, bool> flagged(bool value) => _is.ColumnValue(
    table.flagged,
    value,
  );

  _is.ColumnValue<String, String> reviewNotes(String? value) => _is.ColumnValue(
    table.reviewNotes,
    value,
  );

  _is.ColumnValue<String, String> requestMessage(String? value) =>
      _is.ColumnValue(
        table.requestMessage,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class OwnershipClaimTable extends _is.Table<int?> {
  OwnershipClaimTable({super.tableRelation})
    : super(tableName: 'ownership_claim') {
    updateTable = OwnershipClaimUpdateTable(this);
    reportId = _is.ColumnInt(
      'reportId',
      this,
    );
    claimantId = _is.ColumnUuid(
      'claimantId',
      this,
    );
    relatedLostReportId = _is.ColumnInt(
      'relatedLostReportId',
      this,
    );
    answers = _is.ColumnString(
      'answers',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    evidence = _is.ColumnString(
      'evidence',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    verifiedCharacteristics = _is.ColumnBool(
      'verifiedCharacteristics',
      this,
      hasDefault: true,
    );
    verifiedEvidence = _is.ColumnBool(
      'verifiedEvidence',
      this,
      hasDefault: true,
    );
    flagged = _is.ColumnBool(
      'flagged',
      this,
      hasDefault: true,
    );
    reviewNotes = _is.ColumnString(
      'reviewNotes',
      this,
    );
    requestMessage = _is.ColumnString(
      'requestMessage',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final OwnershipClaimUpdateTable updateTable;

  late final _is.ColumnInt reportId;

  late final _is.ColumnUuid claimantId;

  late final _is.ColumnInt relatedLostReportId;

  late final _is.ColumnString answers;

  late final _is.ColumnString explanation;

  late final _is.ColumnString evidence;

  late final _is.ColumnEnum<_ips2dblt.OwnershipStatus> status;

  late final _is.ColumnBool verifiedCharacteristics;

  late final _is.ColumnBool verifiedEvidence;

  late final _is.ColumnBool flagged;

  late final _is.ColumnString reviewNotes;

  late final _is.ColumnString requestMessage;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    reportId,
    claimantId,
    relatedLostReportId,
    answers,
    explanation,
    evidence,
    status,
    verifiedCharacteristics,
    verifiedEvidence,
    flagged,
    reviewNotes,
    requestMessage,
    createdAt,
    updatedAt,
  ];
}

class OwnershipClaimInclude extends _is.IncludeObject {
  OwnershipClaimInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => OwnershipClaim.t;
}

class OwnershipClaimIncludeList extends _is.IncludeList {
  OwnershipClaimIncludeList._({
    _is.WhereExpressionBuilder<OwnershipClaimTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OwnershipClaim.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OwnershipClaim.t;
}

class OwnershipClaimRepository {
  const OwnershipClaimRepository._();

  /// Returns a list of [OwnershipClaim]s matching the given query parameters.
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
  Future<List<OwnershipClaim>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OwnershipClaimTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OwnershipClaimTable>? orderBy,
    _is.OrderByListBuilder<OwnershipClaimTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OwnershipClaim>(
      where: where?.call(OwnershipClaim.t),
      orderBy: orderBy?.call(OwnershipClaim.t),
      orderByList: orderByList?.call(OwnershipClaim.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OwnershipClaim]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OwnershipClaim.t`.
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
  _ida.Stream<List<OwnershipClaim>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OwnershipClaimTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OwnershipClaimTable>? orderBy,
    _is.OrderByListBuilder<OwnershipClaimTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OwnershipClaim>(
      where: where?.call(OwnershipClaim.t),
      orderBy: orderBy?.call(OwnershipClaim.t),
      orderByList: orderByList?.call(OwnershipClaim.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OwnershipClaim] matching the given query parameters.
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
  Future<OwnershipClaim?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OwnershipClaimTable>? where,
    int? offset,
    _is.OrderByBuilder<OwnershipClaimTable>? orderBy,
    _is.OrderByListBuilder<OwnershipClaimTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OwnershipClaim>(
      where: where?.call(OwnershipClaim.t),
      orderBy: orderBy?.call(OwnershipClaim.t),
      orderByList: orderByList?.call(OwnershipClaim.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OwnershipClaim] by its [id] or null if no such row exists.
  Future<OwnershipClaim?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OwnershipClaim>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OwnershipClaim]s in the list and returns the inserted rows.
  ///
  /// The returned [OwnershipClaim]s will have their `id` fields set.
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
  Future<List<OwnershipClaim>> insert(
    _is.DatabaseSession session,
    List<OwnershipClaim> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OwnershipClaim>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OwnershipClaim] and returns the inserted row.
  ///
  /// The returned [OwnershipClaim] will have its `id` field set.
  Future<OwnershipClaim> insertRow(
    _is.DatabaseSession session,
    OwnershipClaim row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OwnershipClaim>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OwnershipClaim]s in the list and returns the resulting rows.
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
  /// The returned [OwnershipClaim]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OwnershipClaim>> upsert(
    _is.DatabaseSession session,
    List<OwnershipClaim> rows, {
    required _is.ColumnSelections<OwnershipClaimTable> conflictColumns,
    _is.ColumnSelections<OwnershipClaimTable>? updateColumns,
    _is.WhereExpressionBuilder<OwnershipClaimTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OwnershipClaim>(
      rows,
      conflictColumns: conflictColumns(OwnershipClaim.t),
      updateColumns: updateColumns?.call(OwnershipClaim.t),
      updateWhere: updateWhere?.call(OwnershipClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OwnershipClaim] and returns the resulting row.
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
  /// The returned [OwnershipClaim] will have its `id` field set.
  Future<OwnershipClaim?> upsertRow(
    _is.DatabaseSession session,
    OwnershipClaim row, {
    required _is.ColumnSelections<OwnershipClaimTable> conflictColumns,
    _is.ColumnSelections<OwnershipClaimTable>? updateColumns,
    _is.WhereExpressionBuilder<OwnershipClaimTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OwnershipClaim>(
      row,
      conflictColumns: conflictColumns(OwnershipClaim.t),
      updateColumns: updateColumns?.call(OwnershipClaim.t),
      updateWhere: updateWhere?.call(OwnershipClaim.t),
      transaction: transaction,
    );
  }

  /// Updates all [OwnershipClaim]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OwnershipClaim>> update(
    _is.DatabaseSession session,
    List<OwnershipClaim> rows, {
    _is.ColumnSelections<OwnershipClaimTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OwnershipClaim>(
      rows,
      columns: columns?.call(OwnershipClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OwnershipClaim]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OwnershipClaim> updateRow(
    _is.DatabaseSession session,
    OwnershipClaim row, {
    _is.ColumnSelections<OwnershipClaimTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OwnershipClaim>(
      row,
      columns: columns?.call(OwnershipClaim.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OwnershipClaim] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OwnershipClaim?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OwnershipClaimUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OwnershipClaim>(
      id,
      columnValues: columnValues(OwnershipClaim.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OwnershipClaim]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OwnershipClaim>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OwnershipClaimUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OwnershipClaimTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OwnershipClaimTable>? orderBy,
    _is.OrderByListBuilder<OwnershipClaimTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OwnershipClaim>(
      columnValues: columnValues(OwnershipClaim.t.updateTable),
      where: where(OwnershipClaim.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OwnershipClaim.t),
      orderByList: orderByList?.call(OwnershipClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OwnershipClaim]s in the list and returns the deleted rows.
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
  Future<List<OwnershipClaim>> delete(
    _is.DatabaseSession session,
    List<OwnershipClaim> rows, {
    _is.OrderByBuilder<OwnershipClaimTable>? orderBy,
    _is.OrderByListBuilder<OwnershipClaimTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OwnershipClaim>(
      rows,
      orderBy: orderBy?.call(OwnershipClaim.t),
      orderByList: orderByList?.call(OwnershipClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OwnershipClaim].
  Future<OwnershipClaim> deleteRow(
    _is.DatabaseSession session,
    OwnershipClaim row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OwnershipClaim>(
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
  Future<List<OwnershipClaim>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OwnershipClaimTable> where,
    _is.OrderByBuilder<OwnershipClaimTable>? orderBy,
    _is.OrderByListBuilder<OwnershipClaimTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OwnershipClaim>(
      where: where(OwnershipClaim.t),
      orderBy: orderBy?.call(OwnershipClaim.t),
      orderByList: orderByList?.call(OwnershipClaim.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OwnershipClaimTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OwnershipClaim>(
      where: where?.call(OwnershipClaim.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OwnershipClaim] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OwnershipClaimTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OwnershipClaim>(
      where: where(OwnershipClaim.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
