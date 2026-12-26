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

abstract class VerificationQuestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VerificationQuestion._({
    required this.question,
    this.expectedAnswer,
  });

  factory VerificationQuestion({
    required String question,
    String? expectedAnswer,
  }) = _VerificationQuestionImpl;

  factory VerificationQuestion.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return VerificationQuestion(
      question: jsonSerialization['question'] as String,
      expectedAnswer: jsonSerialization['expectedAnswer'] as String?,
    );
  }

  String question;

  String? expectedAnswer;

  /// Returns a shallow copy of this [VerificationQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VerificationQuestion copyWith({
    String? question,
    String? expectedAnswer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VerificationQuestion',
      'question': question,
      if (expectedAnswer != null) 'expectedAnswer': expectedAnswer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VerificationQuestion',
      'question': question,
      if (expectedAnswer != null) 'expectedAnswer': expectedAnswer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VerificationQuestionImpl extends VerificationQuestion {
  _VerificationQuestionImpl({
    required String question,
    String? expectedAnswer,
  }) : super._(
         question: question,
         expectedAnswer: expectedAnswer,
       );

  /// Returns a shallow copy of this [VerificationQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VerificationQuestion copyWith({
    String? question,
    Object? expectedAnswer = _Undefined,
  }) {
    return VerificationQuestion(
      question: question ?? this.question,
      expectedAnswer: expectedAnswer is String?
          ? expectedAnswer
          : this.expectedAnswer,
    );
  }
}
