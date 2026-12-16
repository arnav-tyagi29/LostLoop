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

abstract class ContactMessageCard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContactMessageCard._({
    required this.id,
    required this.requestId,
    required this.message,
    required this.isMine,
    required this.createdAt,
  });

  factory ContactMessageCard({
    required int id,
    required int requestId,
    required String message,
    required bool isMine,
    required DateTime createdAt,
  }) = _ContactMessageCardImpl;

  factory ContactMessageCard.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContactMessageCard(
      id: jsonSerialization['id'] as int,
      requestId: jsonSerialization['requestId'] as int,
      message: jsonSerialization['message'] as String,
      isMine: _isc.BoolJsonExtension.fromJson(jsonSerialization['isMine']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  int requestId;

  String message;

  bool isMine;

  DateTime createdAt;

  /// Returns a shallow copy of this [ContactMessageCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContactMessageCard copyWith({
    int? id,
    int? requestId,
    String? message,
    bool? isMine,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContactMessageCard',
      'id': id,
      'requestId': requestId,
      'message': message,
      'isMine': isMine,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContactMessageCard',
      'id': id,
      'requestId': requestId,
      'message': message,
      'isMine': isMine,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ContactMessageCardImpl extends ContactMessageCard {
  _ContactMessageCardImpl({
    required int id,
    required int requestId,
    required String message,
    required bool isMine,
    required DateTime createdAt,
  }) : super._(
         id: id,
         requestId: requestId,
         message: message,
         isMine: isMine,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ContactMessageCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContactMessageCard copyWith({
    int? id,
    int? requestId,
    String? message,
    bool? isMine,
    DateTime? createdAt,
  }) {
    return ContactMessageCard(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      message: message ?? this.message,
      isMine: isMine ?? this.isMine,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
