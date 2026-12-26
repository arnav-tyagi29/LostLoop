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

abstract class OwnershipEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OwnershipEvent._({
    this.id,
    required this.claimId,
    required this.reportId,
    required this.actorId,
    required this.action,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory OwnershipEvent({
    int? id,
    required int claimId,
    required int reportId,
    required _isc.UuidValue actorId,
    required String action,
    DateTime? createdAt,
  }) = _OwnershipEventImpl;

  factory OwnershipEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return OwnershipEvent(
      id: jsonSerialization['id'] as int?,
      claimId: jsonSerialization['claimId'] as int,
      reportId: jsonSerialization['reportId'] as int,
      actorId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['actorId'],
      ),
      action: jsonSerialization['action'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int claimId;

  int reportId;

  _isc.UuidValue actorId;

  String action;

  DateTime createdAt;

  /// Returns a shallow copy of this [OwnershipEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OwnershipEvent copyWith({
    int? id,
    int? claimId,
    int? reportId,
    _isc.UuidValue? actorId,
    String? action,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OwnershipEvent',
      if (id != null) 'id': id,
      'claimId': claimId,
      'reportId': reportId,
      'actorId': actorId.toJson(),
      'action': action,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OwnershipEvent',
      if (id != null) 'id': id,
      'claimId': claimId,
      'reportId': reportId,
      'actorId': actorId.toJson(),
      'action': action,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OwnershipEventImpl extends OwnershipEvent {
  _OwnershipEventImpl({
    int? id,
    required int claimId,
    required int reportId,
    required _isc.UuidValue actorId,
    required String action,
    DateTime? createdAt,
  }) : super._(
         id: id,
         claimId: claimId,
         reportId: reportId,
         actorId: actorId,
         action: action,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OwnershipEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OwnershipEvent copyWith({
    Object? id = _Undefined,
    int? claimId,
    int? reportId,
    _isc.UuidValue? actorId,
    String? action,
    DateTime? createdAt,
  }) {
    return OwnershipEvent(
      id: id is int? ? id : this.id,
      claimId: claimId ?? this.claimId,
      reportId: reportId ?? this.reportId,
      actorId: actorId ?? this.actorId,
      action: action ?? this.action,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
