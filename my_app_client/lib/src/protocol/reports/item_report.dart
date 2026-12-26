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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../reports/report_kind.dart' as _iu065e91;
import '../reports/report_status.dart' as _i5iav6pq;

abstract class ItemReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ItemReport._({
    this.id,
    required this.kind,
    required this.title,
    required this.description,
    required this.category,
    this.color,
    this.locationLabel,
    this.occurredAt,
    bool? isDemo,
    required this.status,
    DateTime? createdAt,
  }) : isDemo = isDemo ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ItemReport({
    int? id,
    required _iu065e91.ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt,
    bool? isDemo,
    required _i5iav6pq.ReportStatus status,
    DateTime? createdAt,
  }) = _ItemReportImpl;

  factory ItemReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItemReport(
      id: jsonSerialization['id'] as int?,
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['occurredAt'],
            ),
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      status: _i5iav6pq.ReportStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _iu065e91.ReportKind kind;

  String title;

  String description;

  String category;

  String? color;

  String? locationLabel;

  DateTime? occurredAt;

  bool isDemo;

  _i5iav6pq.ReportStatus status;

  DateTime createdAt;

  /// Returns a shallow copy of this [ItemReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ItemReport copyWith({
    int? id,
    _iu065e91.ReportKind? kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt = const _isc.$UndefinedDateTime(),
    bool? isDemo,
    _i5iav6pq.ReportStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemReportImpl extends ItemReport {
  _ItemReportImpl({
    int? id,
    required _iu065e91.ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt,
    bool? isDemo,
    required _i5iav6pq.ReportStatus status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         kind: kind,
         title: title,
         description: description,
         category: category,
         color: color,
         locationLabel: locationLabel,
         occurredAt: occurredAt,
         isDemo: isDemo,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ItemReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ItemReport copyWith({
    Object? id = _Undefined,
    _iu065e91.ReportKind? kind,
    String? title,
    String? description,
    String? category,
    Object? color = _Undefined,
    Object? locationLabel = _Undefined,
    DateTime? occurredAt = const _isc.$UndefinedDateTime(),
    bool? isDemo,
    _i5iav6pq.ReportStatus? status,
    DateTime? createdAt,
  }) {
    return ItemReport(
      id: id is int? ? id : this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      color: color is String? ? color : this.color,
      locationLabel: locationLabel is String?
          ? locationLabel
          : this.locationLabel,
      occurredAt: occurredAt is _isc.UndefinedSentinel
          ? this.occurredAt
          : occurredAt,
      isDemo: isDemo ?? this.isDemo,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
