import 'dart:convert';

import '../generated/protocol.dart';

String encodeVerification(List<VerificationQuestion> questions) => jsonEncode([
  for (final q in questions)
    {'question': q.question.trim(), 'answer': q.expectedAnswer!.trim()},
]);

List<VerificationQuestion> decodeVerification(String? data) {
  if (data == null) return [];
  return [
    for (final q in jsonDecode(data) as List)
      VerificationQuestion(
        question: q['question'] as String,
        expectedAnswer: q['answer'] as String,
      ),
  ];
}

String normalizeAnswer(String value) =>
    value.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');

({int verification, int characteristics, int evidence, int total, bool pending})
ownershipScore(
  List<VerificationQuestion> questions,
  OwnershipClaim claim,
) {
  final answers = jsonDecode(claim.answers) as List;
  var correct = 0;
  for (var i = 0; i < questions.length && i < answers.length; i++) {
    final expected = normalizeAnswer(questions[i].expectedAnswer ?? '');
    if (expected.isNotEmpty &&
        normalizeAnswer(answers[i] as String) == expected) {
      correct++;
    }
  }
  final hasExplanation = claim.explanation?.isNotEmpty ?? false;
  final hasEvidence = claim.evidence?.isNotEmpty ?? false;
  final available =
      (questions.isNotEmpty ? 60 : 0) +
      (hasExplanation ? 20 : 0) +
      (hasEvidence ? 20 : 0);
  if (available == 0) {
    return (
      verification: 0,
      characteristics: 0,
      evidence: 0,
      total: 0,
      pending: false,
    );
  }
  final v = questions.isEmpty
      ? 0
      : (60 * correct / questions.length * 100 / available).round();
  final c = hasExplanation && claim.verifiedCharacteristics
      ? (2000 / available).round()
      : 0;
  final e = hasEvidence && claim.verifiedEvidence
      ? (2000 / available).round()
      : 0;
  return (
    verification: v,
    characteristics: c,
    evidence: e,
    total: (v + c + e).clamp(0, 100),
    pending:
        (hasExplanation && !claim.verifiedCharacteristics) ||
        (hasEvidence && !claim.verifiedEvidence),
  );
}
