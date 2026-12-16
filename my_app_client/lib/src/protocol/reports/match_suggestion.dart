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
import '../reports/report_card.dart' as _i4c38cb3;

abstract class MatchSuggestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchSuggestion._({
    required this.report,
    required this.score,
    required this.explanation,
  });

  factory MatchSuggestion({
    required _i4c38cb3.ReportCard report,
    required double score,
    required String explanation,
  }) = _MatchSuggestionImpl;

  factory MatchSuggestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchSuggestion(
      report: _i1y7gueo.Protocol().deserialize<_i4c38cb3.ReportCard>(
        jsonSerialization['report'],
      ),
      score: (jsonSerialization['score'] as num).toDouble(),
      explanation: jsonSerialization['explanation'] as String,
    );
  }

  _i4c38cb3.ReportCard report;

  double score;

  String explanation;

  /// Returns a shallow copy of this [MatchSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchSuggestion copyWith({
    _i4c38cb3.ReportCard? report,
    double? score,
    String? explanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchSuggestion',
      'report': report.toJson(),
      'score': score,
      'explanation': explanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchSuggestion',
      'report': report.toJsonForProtocol(),
      'score': score,
      'explanation': explanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchSuggestionImpl extends MatchSuggestion {
  _MatchSuggestionImpl({
    required _i4c38cb3.ReportCard report,
    required double score,
    required String explanation,
  }) : super._(
         report: report,
         score: score,
         explanation: explanation,
       );

  /// Returns a shallow copy of this [MatchSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchSuggestion copyWith({
    _i4c38cb3.ReportCard? report,
    double? score,
    String? explanation,
  }) {
    return MatchSuggestion(
      report: report ?? this.report.copyWith(),
      score: score ?? this.score,
      explanation: explanation ?? this.explanation,
    );
  }
}
