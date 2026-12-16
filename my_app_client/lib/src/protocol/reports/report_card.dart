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

abstract class ReportCard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportCard._({
    required this.id,
    required this.kind,
    required this.title,
    required this.description,
    required this.category,
    this.color,
    this.locationLabel,
    this.photoUrl,
    required this.createdAt,
  });

  factory ReportCard({
    required int id,
    required _iu065e91.ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    String? photoUrl,
    required DateTime createdAt,
  }) = _ReportCardImpl;

  factory ReportCard.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportCard(
      id: jsonSerialization['id'] as int,
      kind: _iu065e91.ReportKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      color: jsonSerialization['color'] as String?,
      locationLabel: jsonSerialization['locationLabel'] as String?,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  _iu065e91.ReportKind kind;

  String title;

  String description;

  String category;

  String? color;

  String? locationLabel;

  String? photoUrl;

  DateTime createdAt;

  /// Returns a shallow copy of this [ReportCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportCard copyWith({
    int? id,
    _iu065e91.ReportKind? kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
    String? photoUrl,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportCard',
      'id': id,
      'kind': kind.toJson(),
      'title': title,
      'description': description,
      'category': category,
      if (color != null) 'color': color,
      if (locationLabel != null) 'locationLabel': locationLabel,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportCard',
      'id': id,
      'kind': kind.toJson(),
      'title': title,
      'description': description,
      'category': category,
      if (color != null) 'color': color,
      if (locationLabel != null) 'locationLabel': locationLabel,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReportCardImpl extends ReportCard {
  _ReportCardImpl({
    required int id,
    required _iu065e91.ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    String? photoUrl,
    required DateTime createdAt,
  }) : super._(
         id: id,
         kind: kind,
         title: title,
         description: description,
         category: category,
         color: color,
         locationLabel: locationLabel,
         photoUrl: photoUrl,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReportCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportCard copyWith({
    int? id,
    _iu065e91.ReportKind? kind,
    String? title,
    String? description,
    String? category,
    Object? color = _Undefined,
    Object? locationLabel = _Undefined,
    Object? photoUrl = _Undefined,
    DateTime? createdAt,
  }) {
    return ReportCard(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      color: color is String? ? color : this.color,
      locationLabel: locationLabel is String?
          ? locationLabel
          : this.locationLabel,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
