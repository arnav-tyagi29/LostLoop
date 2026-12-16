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
import 'package:my_app_client/src/protocol/protocol.dart' as _i1y7gueo;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class AiReportDraft
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiReportDraft._({
    required this.suggestedTitle,
    required this.suggestedDescription,
    required this.suggestedCategory,
    this.suggestedColor,
    required this.attributes,
    required this.disclaimer,
  });

  factory AiReportDraft({
    required String suggestedTitle,
    required String suggestedDescription,
    required String suggestedCategory,
    String? suggestedColor,
    required Map<String, String> attributes,
    required String disclaimer,
  }) = _AiReportDraftImpl;

  factory AiReportDraft.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiReportDraft(
      suggestedTitle: jsonSerialization['suggestedTitle'] as String,
      suggestedDescription: jsonSerialization['suggestedDescription'] as String,
      suggestedCategory: jsonSerialization['suggestedCategory'] as String,
      suggestedColor: jsonSerialization['suggestedColor'] as String?,
      attributes: _i1y7gueo.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['attributes'],
      ),
      disclaimer: jsonSerialization['disclaimer'] as String,
    );
  }

  String suggestedTitle;

  String suggestedDescription;

  String suggestedCategory;

  String? suggestedColor;

  Map<String, String> attributes;

  String disclaimer;

  /// Returns a shallow copy of this [AiReportDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiReportDraft copyWith({
    String? suggestedTitle,
    String? suggestedDescription,
    String? suggestedCategory,
    String? suggestedColor,
    Map<String, String>? attributes,
    String? disclaimer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiReportDraft',
      'suggestedTitle': suggestedTitle,
      'suggestedDescription': suggestedDescription,
      'suggestedCategory': suggestedCategory,
      if (suggestedColor != null) 'suggestedColor': suggestedColor,
      'attributes': attributes.toJson(),
      'disclaimer': disclaimer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiReportDraft',
      'suggestedTitle': suggestedTitle,
      'suggestedDescription': suggestedDescription,
      'suggestedCategory': suggestedCategory,
      if (suggestedColor != null) 'suggestedColor': suggestedColor,
      'attributes': attributes.toJson(),
      'disclaimer': disclaimer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AiReportDraftImpl extends AiReportDraft {
  _AiReportDraftImpl({
    required String suggestedTitle,
    required String suggestedDescription,
    required String suggestedCategory,
    String? suggestedColor,
    required Map<String, String> attributes,
    required String disclaimer,
  }) : super._(
         suggestedTitle: suggestedTitle,
         suggestedDescription: suggestedDescription,
         suggestedCategory: suggestedCategory,
         suggestedColor: suggestedColor,
         attributes: attributes,
         disclaimer: disclaimer,
       );

  /// Returns a shallow copy of this [AiReportDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiReportDraft copyWith({
    String? suggestedTitle,
    String? suggestedDescription,
    String? suggestedCategory,
    Object? suggestedColor = _Undefined,
    Map<String, String>? attributes,
    String? disclaimer,
  }) {
    return AiReportDraft(
      suggestedTitle: suggestedTitle ?? this.suggestedTitle,
      suggestedDescription: suggestedDescription ?? this.suggestedDescription,
      suggestedCategory: suggestedCategory ?? this.suggestedCategory,
      suggestedColor: suggestedColor is String?
          ? suggestedColor
          : this.suggestedColor,
      attributes:
          attributes ??
          this.attributes.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      disclaimer: disclaimer ?? this.disclaimer,
    );
  }
}
