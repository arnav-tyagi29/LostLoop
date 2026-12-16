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

abstract class ContactRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContactRequest._({
    this.id,
    required this.reportId,
    required this.message,
    this.reply,
    required this.status,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ContactRequest({
    int? id,
    required int reportId,
    required String message,
    String? reply,
    required _ivufa7lo.ContactStatus status,
    DateTime? createdAt,
  }) = _ContactRequestImpl;

  factory ContactRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContactRequest(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      message: jsonSerialization['message'] as String,
      reply: jsonSerialization['reply'] as String?,
      status: _ivufa7lo.ContactStatus.fromJson(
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

  int reportId;

  String message;

  String? reply;

  _ivufa7lo.ContactStatus status;

  DateTime createdAt;

  /// Returns a shallow copy of this [ContactRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContactRequest copyWith({
    int? id,
    int? reportId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContactRequestImpl extends ContactRequest {
  _ContactRequestImpl({
    int? id,
    required int reportId,
    required String message,
    String? reply,
    required _ivufa7lo.ContactStatus status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         reportId: reportId,
         message: message,
         reply: reply,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ContactRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContactRequest copyWith({
    Object? id = _Undefined,
    int? reportId,
    String? message,
    Object? reply = _Undefined,
    _ivufa7lo.ContactStatus? status,
    DateTime? createdAt,
  }) {
    return ContactRequest(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      message: message ?? this.message,
      reply: reply is String? ? reply : this.reply,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
