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
import '../reports/ownership_status.dart' as _ips2dblt;

abstract class OwnershipClaim
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OwnershipClaim._({
    this.id,
    required this.reportId,
    required this.claimantId,
    this.relatedLostReportId,
    required this.answers,
    this.explanation,
    this.evidence,
    required this.status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    this.reviewNotes,
    this.requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : verifiedCharacteristics = verifiedCharacteristics ?? false,
       verifiedEvidence = verifiedEvidence ?? false,
       flagged = flagged ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory OwnershipClaim({
    int? id,
    required int reportId,
    required _isc.UuidValue claimantId,
    int? relatedLostReportId,
    required String answers,
    String? explanation,
    String? evidence,
    required _ips2dblt.OwnershipStatus status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    String? reviewNotes,
    String? requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _OwnershipClaimImpl;

  factory OwnershipClaim.fromJson(Map<String, dynamic> jsonSerialization) {
    return OwnershipClaim(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      claimantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['claimantId'],
      ),
      relatedLostReportId: jsonSerialization['relatedLostReportId'] as int?,
      answers: jsonSerialization['answers'] as String,
      explanation: jsonSerialization['explanation'] as String?,
      evidence: jsonSerialization['evidence'] as String?,
      status: _ips2dblt.OwnershipStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      verifiedCharacteristics:
          jsonSerialization['verifiedCharacteristics'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['verifiedCharacteristics'],
            ),
      verifiedEvidence: jsonSerialization['verifiedEvidence'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['verifiedEvidence'],
            ),
      flagged: jsonSerialization['flagged'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['flagged']),
      reviewNotes: jsonSerialization['reviewNotes'] as String?,
      requestMessage: jsonSerialization['requestMessage'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int reportId;

  _isc.UuidValue claimantId;

  int? relatedLostReportId;

  String answers;

  String? explanation;

  String? evidence;

  _ips2dblt.OwnershipStatus status;

  bool verifiedCharacteristics;

  bool verifiedEvidence;

  bool flagged;

  String? reviewNotes;

  String? requestMessage;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [OwnershipClaim]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OwnershipClaim copyWith({
    int? id,
    int? reportId,
    _isc.UuidValue? claimantId,
    int? relatedLostReportId,
    String? answers,
    String? explanation,
    String? evidence,
    _ips2dblt.OwnershipStatus? status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    String? reviewNotes,
    String? requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OwnershipClaim',
      if (id != null) 'id': id,
      'reportId': reportId,
      'claimantId': claimantId.toJson(),
      if (relatedLostReportId != null)
        'relatedLostReportId': relatedLostReportId,
      'answers': answers,
      if (explanation != null) 'explanation': explanation,
      if (evidence != null) 'evidence': evidence,
      'status': status.toJson(),
      'verifiedCharacteristics': verifiedCharacteristics,
      'verifiedEvidence': verifiedEvidence,
      'flagged': flagged,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (requestMessage != null) 'requestMessage': requestMessage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OwnershipClaim',
      if (id != null) 'id': id,
      'reportId': reportId,
      'claimantId': claimantId.toJson(),
      if (relatedLostReportId != null)
        'relatedLostReportId': relatedLostReportId,
      'answers': answers,
      if (explanation != null) 'explanation': explanation,
      if (evidence != null) 'evidence': evidence,
      'status': status.toJson(),
      'verifiedCharacteristics': verifiedCharacteristics,
      'verifiedEvidence': verifiedEvidence,
      'flagged': flagged,
      if (reviewNotes != null) 'reviewNotes': reviewNotes,
      if (requestMessage != null) 'requestMessage': requestMessage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OwnershipClaimImpl extends OwnershipClaim {
  _OwnershipClaimImpl({
    int? id,
    required int reportId,
    required _isc.UuidValue claimantId,
    int? relatedLostReportId,
    required String answers,
    String? explanation,
    String? evidence,
    required _ips2dblt.OwnershipStatus status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    String? reviewNotes,
    String? requestMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         reportId: reportId,
         claimantId: claimantId,
         relatedLostReportId: relatedLostReportId,
         answers: answers,
         explanation: explanation,
         evidence: evidence,
         status: status,
         verifiedCharacteristics: verifiedCharacteristics,
         verifiedEvidence: verifiedEvidence,
         flagged: flagged,
         reviewNotes: reviewNotes,
         requestMessage: requestMessage,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OwnershipClaim]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OwnershipClaim copyWith({
    Object? id = _Undefined,
    int? reportId,
    _isc.UuidValue? claimantId,
    Object? relatedLostReportId = _Undefined,
    String? answers,
    Object? explanation = _Undefined,
    Object? evidence = _Undefined,
    _ips2dblt.OwnershipStatus? status,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
    bool? flagged,
    Object? reviewNotes = _Undefined,
    Object? requestMessage = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OwnershipClaim(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      claimantId: claimantId ?? this.claimantId,
      relatedLostReportId: relatedLostReportId is int?
          ? relatedLostReportId
          : this.relatedLostReportId,
      answers: answers ?? this.answers,
      explanation: explanation is String? ? explanation : this.explanation,
      evidence: evidence is String? ? evidence : this.evidence,
      status: status ?? this.status,
      verifiedCharacteristics:
          verifiedCharacteristics ?? this.verifiedCharacteristics,
      verifiedEvidence: verifiedEvidence ?? this.verifiedEvidence,
      flagged: flagged ?? this.flagged,
      reviewNotes: reviewNotes is String? ? reviewNotes : this.reviewNotes,
      requestMessage: requestMessage is String?
          ? requestMessage
          : this.requestMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
