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
import '../reports/contact_status.dart' as _ivufa7lo;

abstract class ContactRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ContactRequest._({
    this.id,
    required this.reportId,
    this.requesterId,
    this.recipientId,
    required this.message,
    this.reply,
    required this.status,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ContactRequest({
    int? id,
    required int reportId,
    _is.UuidValue? requesterId,
    _is.UuidValue? recipientId,
    required String message,
    String? reply,
    required _ivufa7lo.ContactStatus status,
    DateTime? createdAt,
  }) = _ContactRequestImpl;

  factory ContactRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContactRequest(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      requesterId: jsonSerialization['requesterId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['requesterId'],
            ),
      recipientId: jsonSerialization['recipientId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['recipientId'],
            ),
      message: jsonSerialization['message'] as String,
      reply: jsonSerialization['reply'] as String?,
      status: _ivufa7lo.ContactStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ContactRequestTable();

  static const db = ContactRequestRepository._();

  @override
  int? id;

  int reportId;

  _is.UuidValue? requesterId;

  _is.UuidValue? recipientId;

  String message;

  String? reply;

  _ivufa7lo.ContactStatus status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ContactRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ContactRequest copyWith({
    int? id,
    int? reportId,
    _is.UuidValue? requesterId = const _is.$UndefinedUuidValue(),
    _is.UuidValue? recipientId = const _is.$UndefinedUuidValue(),
    String? message,
    String? reply,
    _ivufa7lo.ContactStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContactRequest',
      if (id != null) 'id': id,
      'reportId': reportId,
      if (requesterId != null) 'requesterId': requesterId?.toJson(),
      if (recipientId != null) 'recipientId': recipientId?.toJson(),
      'message': message,
      if (reply != null) 'reply': reply,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContactRequest',
      if (id != null) 'id': id,
      'reportId': reportId,
      'message': message,
      if (reply != null) 'reply': reply,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static ContactRequestInclude include() {
    return ContactRequestInclude._();
  }

  static ContactRequestIncludeList includeList({
    _is.WhereExpressionBuilder<ContactRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContactRequestTable>? orderBy,
    _is.OrderByListBuilder<ContactRequestTable>? orderByList,
    ContactRequestInclude? include,
  }) {
    return ContactRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ContactRequest.t),
      orderByList: orderByList?.call(ContactRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContactRequestImpl extends ContactRequest {
  _ContactRequestImpl({
    int? id,
    required int reportId,
    _is.UuidValue? requesterId,
    _is.UuidValue? recipientId,
    required String message,
    String? reply,
    required _ivufa7lo.ContactStatus status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         reportId: reportId,
         requesterId: requesterId,
         recipientId: recipientId,
         message: message,
         reply: reply,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ContactRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ContactRequest copyWith({
    Object? id = _Undefined,
    int? reportId,
    _is.UuidValue? requesterId = const _is.$UndefinedUuidValue(),
    _is.UuidValue? recipientId = const _is.$UndefinedUuidValue(),
    String? message,
    Object? reply = _Undefined,
    _ivufa7lo.ContactStatus? status,
    DateTime? createdAt,
  }) {
    return ContactRequest(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      requesterId: requesterId is _is.UndefinedSentinel
          ? this.requesterId
          : requesterId,
      recipientId: recipientId is _is.UndefinedSentinel
          ? this.recipientId
          : recipientId,
      message: message ?? this.message,
      reply: reply is String? ? reply : this.reply,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ContactRequestUpdateTable extends _is.UpdateTable<ContactRequestTable> {
  ContactRequestUpdateTable(super.table);

  _is.ColumnValue<int, int> reportId(int value) => _is.ColumnValue(
    table.reportId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> requesterId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.requesterId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> recipientId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.recipientId,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<String, String> reply(String? value) => _is.ColumnValue(
    table.reply,
    value,
  );

  _is.ColumnValue<_ivufa7lo.ContactStatus, _ivufa7lo.ContactStatus> status(
    _ivufa7lo.ContactStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ContactRequestTable extends _is.Table<int?> {
  ContactRequestTable({super.tableRelation})
    : super(tableName: 'contact_request') {
    updateTable = ContactRequestUpdateTable(this);
    reportId = _is.ColumnInt(
      'reportId',
      this,
    );
    requesterId = _is.ColumnUuid(
      'requesterId',
      this,
    );
    recipientId = _is.ColumnUuid(
      'recipientId',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    reply = _is.ColumnString(
      'reply',
      this,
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
  }

  late final ContactRequestUpdateTable updateTable;

  late final _is.ColumnInt reportId;

  late final _is.ColumnUuid requesterId;

  late final _is.ColumnUuid recipientId;

  late final _is.ColumnString message;

  late final _is.ColumnString reply;

  late final _is.ColumnEnum<_ivufa7lo.ContactStatus> status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    reportId,
    requesterId,
    recipientId,
    message,
    reply,
    status,
    createdAt,
  ];
}

class ContactRequestInclude extends _is.IncludeObject {
  ContactRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ContactRequest.t;
}

class ContactRequestIncludeList extends _is.IncludeList {
  ContactRequestIncludeList._({
    _is.WhereExpressionBuilder<ContactRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ContactRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ContactRequest.t;
}

class ContactRequestRepository {
  const ContactRequestRepository._();

  /// Returns a list of [ContactRequest]s matching the given query parameters.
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
  Future<List<ContactRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContactRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContactRequestTable>? orderBy,
    _is.OrderByListBuilder<ContactRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ContactRequest>(
      where: where?.call(ContactRequest.t),
      orderBy: orderBy?.call(ContactRequest.t),
      orderByList: orderByList?.call(ContactRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ContactRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ContactRequest.t`.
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
  _ida.Stream<List<ContactRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContactRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContactRequestTable>? orderBy,
    _is.OrderByListBuilder<ContactRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ContactRequest>(
      where: where?.call(ContactRequest.t),
      orderBy: orderBy?.call(ContactRequest.t),
      orderByList: orderByList?.call(ContactRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ContactRequest] matching the given query parameters.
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
  Future<ContactRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContactRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<ContactRequestTable>? orderBy,
    _is.OrderByListBuilder<ContactRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ContactRequest>(
      where: where?.call(ContactRequest.t),
      orderBy: orderBy?.call(ContactRequest.t),
      orderByList: orderByList?.call(ContactRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ContactRequest] by its [id] or null if no such row exists.
  Future<ContactRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ContactRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ContactRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [ContactRequest]s will have their `id` fields set.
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
  Future<List<ContactRequest>> insert(
    _is.DatabaseSession session,
    List<ContactRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ContactRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ContactRequest] and returns the inserted row.
  ///
  /// The returned [ContactRequest] will have its `id` field set.
  Future<ContactRequest> insertRow(
    _is.DatabaseSession session,
    ContactRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ContactRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ContactRequest]s in the list and returns the resulting rows.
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
  /// The returned [ContactRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ContactRequest>> upsert(
    _is.DatabaseSession session,
    List<ContactRequest> rows, {
    required _is.ColumnSelections<ContactRequestTable> conflictColumns,
    _is.ColumnSelections<ContactRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<ContactRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ContactRequest>(
      rows,
      conflictColumns: conflictColumns(ContactRequest.t),
      updateColumns: updateColumns?.call(ContactRequest.t),
      updateWhere: updateWhere?.call(ContactRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ContactRequest] and returns the resulting row.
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
  /// The returned [ContactRequest] will have its `id` field set.
  Future<ContactRequest?> upsertRow(
    _is.DatabaseSession session,
    ContactRequest row, {
    required _is.ColumnSelections<ContactRequestTable> conflictColumns,
    _is.ColumnSelections<ContactRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<ContactRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ContactRequest>(
      row,
      conflictColumns: conflictColumns(ContactRequest.t),
      updateColumns: updateColumns?.call(ContactRequest.t),
      updateWhere: updateWhere?.call(ContactRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [ContactRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ContactRequest>> update(
    _is.DatabaseSession session,
    List<ContactRequest> rows, {
    _is.ColumnSelections<ContactRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ContactRequest>(
      rows,
      columns: columns?.call(ContactRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ContactRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ContactRequest> updateRow(
    _is.DatabaseSession session,
    ContactRequest row, {
    _is.ColumnSelections<ContactRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ContactRequest>(
      row,
      columns: columns?.call(ContactRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ContactRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ContactRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ContactRequestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ContactRequest>(
      id,
      columnValues: columnValues(ContactRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ContactRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ContactRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ContactRequestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ContactRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContactRequestTable>? orderBy,
    _is.OrderByListBuilder<ContactRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ContactRequest>(
      columnValues: columnValues(ContactRequest.t.updateTable),
      where: where(ContactRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ContactRequest.t),
      orderByList: orderByList?.call(ContactRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ContactRequest]s in the list and returns the deleted rows.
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
  Future<List<ContactRequest>> delete(
    _is.DatabaseSession session,
    List<ContactRequest> rows, {
    _is.OrderByBuilder<ContactRequestTable>? orderBy,
    _is.OrderByListBuilder<ContactRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ContactRequest>(
      rows,
      orderBy: orderBy?.call(ContactRequest.t),
      orderByList: orderByList?.call(ContactRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ContactRequest].
  Future<ContactRequest> deleteRow(
    _is.DatabaseSession session,
    ContactRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ContactRequest>(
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
  Future<List<ContactRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ContactRequestTable> where,
    _is.OrderByBuilder<ContactRequestTable>? orderBy,
    _is.OrderByListBuilder<ContactRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ContactRequest>(
      where: where(ContactRequest.t),
      orderBy: orderBy?.call(ContactRequest.t),
      orderByList: orderByList?.call(ContactRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContactRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ContactRequest>(
      where: where?.call(ContactRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ContactRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ContactRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ContactRequest>(
      where: where(ContactRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
