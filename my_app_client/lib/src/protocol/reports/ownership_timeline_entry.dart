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

abstract class OwnershipTimelineEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OwnershipTimelineEntry._({
    required this.action,
    required this.createdAt,
  });

  factory OwnershipTimelineEntry({
    required String action,
    required DateTime createdAt,
  }) = _OwnershipTimelineEntryImpl;

  factory OwnershipTimelineEntry.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OwnershipTimelineEntry(
      action: jsonSerialization['action'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String action;

  DateTime createdAt;

  /// Returns a shallow copy of this [OwnershipTimelineEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OwnershipTimelineEntry copyWith({
    String? action,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OwnershipTimelineEntry',
      'action': action,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OwnershipTimelineEntry',
      'action': action,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OwnershipTimelineEntryImpl extends OwnershipTimelineEntry {
  _OwnershipTimelineEntryImpl({
    required String action,
    required DateTime createdAt,
  }) : super._(
         action: action,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OwnershipTimelineEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OwnershipTimelineEntry copyWith({
    String? action,
    DateTime? createdAt,
  }) {
    return OwnershipTimelineEntry(
      action: action ?? this.action,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
