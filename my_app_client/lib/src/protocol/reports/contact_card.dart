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
import '../reports/contact_status.dart' as _ivufa7lo;
import '../reports/report_kind.dart' as _iu065e91;
import '../reports/report_status.dart' as _i5iav6pq;

abstract class ContactCard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContactCard._({
    required this.id,
    required this.reportId,
    required this.reportTitle,
    required this.message,
    this.reply,
    required this.status,
    required this.isIncoming,
    required this.createdAt,
    this.reportKind,
    this.reportStatus,
  });

  factory ContactCard({
    required int id,
    required int reportId,
    required String reportTitle,
    required String message,
    String? reply,
    required _ivufa7lo.ContactStatus status,
    required bool isIncoming,
    required DateTime createdAt,
    _iu065e91.ReportKind? reportKind,
    _i5iav6pq.ReportStatus? reportStatus,
  }) = _ContactCardImpl;

  factory ContactCard.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContactCard(
      id: jsonSerialization['id'] as int,
      reportId: jsonSerialization['reportId'] as int,
      reportTitle: jsonSerialization['reportTitle'] as String,
      message: jsonSerialization['message'] as String,
      reply: jsonSerialization['reply'] as String?,
      status: _ivufa7lo.ContactStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      isIncoming: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isIncoming'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      reportKind: jsonSerialization['reportKind'] == null
          ? null
          : _iu065e91.ReportKind.fromJson(
              (jsonSerialization['reportKind'] as String),
            ),
      reportStatus: jsonSerialization['reportStatus'] == null
          ? null
          : _i5iav6pq.ReportStatus.fromJson(
              (jsonSerialization['reportStatus'] as String),
            ),
    );
  }

  int id;

  int reportId;

  String reportTitle;

  String message;

  String? reply;

  _ivufa7lo.ContactStatus status;

  bool isIncoming;

  DateTime createdAt;

  _iu065e91.ReportKind? reportKind;

  _i5iav6pq.ReportStatus? reportStatus;

  /// Returns a shallow copy of this [ContactCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContactCard copyWith({
    int? id,
    int? reportId,
    String? reportTitle,
    String? message,
    String? reply,
    _ivufa7lo.ContactStatus? status,
    bool? isIncoming,
    DateTime? createdAt,
    _iu065e91.ReportKind? reportKind,
    _i5iav6pq.ReportStatus? reportStatus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContactCard',
      'id': id,
      'reportId': reportId,
      'reportTitle': reportTitle,
      'message': message,
      if (reply != null) 'reply': reply,
      'status': status.toJson(),
      'isIncoming': isIncoming,
      'createdAt': createdAt.toJson(),
      if (reportKind != null) 'reportKind': reportKind?.toJson(),
      if (reportStatus != null) 'reportStatus': reportStatus?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContactCard',
      'id': id,
      'reportId': reportId,
      'reportTitle': reportTitle,
      'message': message,
      if (reply != null) 'reply': reply,
      'status': status.toJson(),
      'isIncoming': isIncoming,
      'createdAt': createdAt.toJson(),
      if (reportKind != null) 'reportKind': reportKind?.toJson(),
      if (reportStatus != null) 'reportStatus': reportStatus?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContactCardImpl extends ContactCard {
  _ContactCardImpl({
    required int id,
    required int reportId,
    required String reportTitle,
    required String message,
    String? reply,
    required _ivufa7lo.ContactStatus status,
    required bool isIncoming,
    required DateTime createdAt,
    _iu065e91.ReportKind? reportKind,
    _i5iav6pq.ReportStatus? reportStatus,
  }) : super._(
         id: id,
         reportId: reportId,
         reportTitle: reportTitle,
         message: message,
         reply: reply,
         status: status,
         isIncoming: isIncoming,
         createdAt: createdAt,
         reportKind: reportKind,
         reportStatus: reportStatus,
       );

  /// Returns a shallow copy of this [ContactCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContactCard copyWith({
    int? id,
    int? reportId,
    String? reportTitle,
    String? message,
    Object? reply = _Undefined,
    _ivufa7lo.ContactStatus? status,
    bool? isIncoming,
    DateTime? createdAt,
    Object? reportKind = _Undefined,
    Object? reportStatus = _Undefined,
  }) {
    return ContactCard(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      reportTitle: reportTitle ?? this.reportTitle,
      message: message ?? this.message,
      reply: reply is String? ? reply : this.reply,
      status: status ?? this.status,
      isIncoming: isIncoming ?? this.isIncoming,
      createdAt: createdAt ?? this.createdAt,
      reportKind: reportKind is _iu065e91.ReportKind?
          ? reportKind
          : this.reportKind,
      reportStatus: reportStatus is _i5iav6pq.ReportStatus?
          ? reportStatus
          : this.reportStatus,
    );
  }
}
