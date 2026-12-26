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
import '../reports/ownership_status.dart' as _ips2dblt;
import '../reports/verification_question.dart' as _i2g92bjk;

abstract class OwnershipView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OwnershipView._({
    required this.id,
    required this.reportId,
    required this.reportTitle,
    required this.status,
    required this.questions,
    required this.answers,
    this.explanation,
    this.evidence,
    required this.score,
    required this.verificationPoints,
    required this.characteristicPoints,
    required this.evidencePoints,
    required this.pendingReview,
    required this.flagged,
    this.reviewNotes,
    this.requestMessage,
    required this.isFinder,
    required this.createdAt,
  });

  factory OwnershipView({
    required int id,
    required int reportId,
    required String reportTitle,
    required _ips2dblt.OwnershipStatus status,
    required List<_i2g92bjk.VerificationQuestion> questions,
    required List<String> answers,
    String? explanation,
    String? evidence,
    required int score,
    required int verificationPoints,
    required int characteristicPoints,
    required int evidencePoints,
    required bool pendingReview,
    required bool flagged,
    String? reviewNotes,
    String? requestMessage,
    required bool isFinder,
    required DateTime createdAt,
  }) = _OwnershipViewImpl;

  factory OwnershipView.fromJson(Map<String, dynamic> jsonSerialization) {
    return OwnershipView(
      id: jsonSerialization['id'] as int,
      reportId: jsonSerialization['reportId'] as int,
      reportTitle: jsonSerialization['reportTitle'] as String,
      status: _ips2dblt.OwnershipStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      questions: _i1y7gueo.Protocol()
          .deserialize<List<_i2g92bjk.VerificationQuestion>>(
            jsonSerialization['questions'],
          ),
      answers: _i1y7gueo.Protocol().deserialize<List<String>>(
        jsonSerialization['answers'],
      ),
      explanation: jsonSerialization['explanation'] as String?,
      evidence: jsonSerialization['evidence'] as String?,
      score: jsonSerialization['score'] as int,
      verificationPoints: jsonSerialization['verificationPoints'] as int,
      characteristicPoints: jsonSerialization['characteristicPoints'] as int,
      evidencePoints: jsonSerialization['evidencePoints'] as int,
      pendingReview: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['pendingReview'],
      ),
      flagged: _isc.BoolJsonExtension.fromJson(jsonSerialization['flagged']),
      reviewNotes: jsonSerialization['reviewNotes'] as String?,
      requestMessage: jsonSerialization['requestMessage'] as String?,
      isFinder: _isc.BoolJsonExtension.fromJson(jsonSerialization['isFinder']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  int reportId;

  String reportTitle;

  _ips2dblt.OwnershipStatus status;

  List<_i2g92bjk.VerificationQuestion> questions;

  List<String> answers;

  String? explanation;

  String? evidence;

  int score;

  int verificationPoints;

  int characteristicPoints;

  int evidencePoints;

  bool pendingReview;

  bool flagged;

  String? reviewNotes;

  String? requestMessage;

  bool isFinder;

  DateTime createdAt;

  /// Returns a shallow copy of this [OwnershipView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OwnershipView copyWith({
    int? id,
    int? reportId,
    String? reportTitle,
    _ips2dblt.OwnershipStatus? status,
    List<_i2g92bjk.VerificationQuestion>? questions,
    List<String>? answers,
    String? explanation,
    String? evidence,
    int? score,
    int? verificationPoints,
    int? characteristicPoints,
    int? evidencePoints,
    bool? pendingReview,
    bool? flagged,
    String? reviewNotes,
    String? requestMessage,
    bool? isFinder,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OwnershipView',
      'id': id,
      'reportId': reportId,
      'reportTitle': reportTitle,
      'status': status.toJson(),
      'questions': questions.toJson(valueToJson: (v) => v.toJson()),
      'answers': answers.toJson(),
      if (explanation != null) 'explanation': explanation,
      if (evidence != null) 'evidence': evidence,
      'score': score,
      'verificationPoints': verificationPoints,
      'characteristicPoints': characteristicPoints,
      'evidencePoints': evidencePoints,
      'pendingReview': pendingReview,
      'flagged': flagged,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (requestMessage != null) 'requestMessage': requestMessage,
      'isFinder': isFinder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OwnershipView',
      'id': id,
      'reportId': reportId,
      'reportTitle': reportTitle,
      'status': status.toJson(),
      'questions': questions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'answers': answers.toJson(),
      if (explanation != null) 'explanation': explanation,
      if (evidence != null) 'evidence': evidence,
      'score': score,
      'verificationPoints': verificationPoints,
      'characteristicPoints': characteristicPoints,
      'evidencePoints': evidencePoints,
      'pendingReview': pendingReview,
      'flagged': flagged,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (requestMessage != null) 'requestMessage': requestMessage,
      'isFinder': isFinder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OwnershipViewImpl extends OwnershipView {
  _OwnershipViewImpl({
    required int id,
    required int reportId,
    required String reportTitle,
    required _ips2dblt.OwnershipStatus status,
    required List<_i2g92bjk.VerificationQuestion> questions,
    required List<String> answers,
    String? explanation,
    String? evidence,
    required int score,
    required int verificationPoints,
    required int characteristicPoints,
    required int evidencePoints,
    required bool pendingReview,
    required bool flagged,
    String? reviewNotes,
    String? requestMessage,
    required bool isFinder,
    required DateTime createdAt,
  }) : super._(
         id: id,
         reportId: reportId,
         reportTitle: reportTitle,
         status: status,
         questions: questions,
         answers: answers,
         explanation: explanation,
         evidence: evidence,
         score: score,
         verificationPoints: verificationPoints,
         characteristicPoints: characteristicPoints,
         evidencePoints: evidencePoints,
         pendingReview: pendingReview,
         flagged: flagged,
         reviewNotes: reviewNotes,
         requestMessage: requestMessage,
         isFinder: isFinder,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OwnershipView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OwnershipView copyWith({
    int? id,
    int? reportId,
    String? reportTitle,
    _ips2dblt.OwnershipStatus? status,
    List<_i2g92bjk.VerificationQuestion>? questions,
    List<String>? answers,
    Object? explanation = _Undefined,
    Object? evidence = _Undefined,
    int? score,
    int? verificationPoints,
    int? characteristicPoints,
    int? evidencePoints,
    bool? pendingReview,
    bool? flagged,
    Object? reviewNotes = _Undefined,
    Object? requestMessage = _Undefined,
    bool? isFinder,
    DateTime? createdAt,
  }) {
    return OwnershipView(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      reportTitle: reportTitle ?? this.reportTitle,
      status: status ?? this.status,
      questions:
          questions ?? this.questions.map((e0) => e0.copyWith()).toList(),
      answers: answers ?? this.answers.map((e0) => e0).toList(),
      explanation: explanation is String? ? explanation : this.explanation,
      evidence: evidence is String? ? evidence : this.evidence,
      score: score ?? this.score,
      verificationPoints: verificationPoints ?? this.verificationPoints,
      characteristicPoints: characteristicPoints ?? this.characteristicPoints,
      evidencePoints: evidencePoints ?? this.evidencePoints,
      pendingReview: pendingReview ?? this.pendingReview,
      flagged: flagged ?? this.flagged,
      reviewNotes: reviewNotes is String? ? reviewNotes : this.reviewNotes,
      requestMessage: requestMessage is String?
          ? requestMessage
          : this.requestMessage,
      isFinder: isFinder ?? this.isFinder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
