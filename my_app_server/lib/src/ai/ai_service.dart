import 'dart:math' as math;

import '../generated/protocol.dart';

abstract interface class AiService {
  List<double> embedText(String text);

  double similarity(ItemReport first, ItemReport second);

  String explainMatch(ItemReport first, ItemReport second);
}

/// Deterministic development implementation used when no model API key is set.
/// Replace this service with a provider adapter without changing endpoints.
class MockAiService implements AiService {
  const MockAiService();

  static const _dimensions = 64;
  static const _ignoredWords = {
    'and',
    'for',
    'the',
    'with',
    'from',
    'that',
    'this',
    'was',
    'are',
  };

  @override
  List<double> embedText(String text) {
    final vector = List<double>.filled(_dimensions, 0);
    for (final token in _tokens(text)) {
      vector[_stableHash(token) % _dimensions] += 1;
    }

    final length = vector.fold<double>(0, (sum, value) => sum + value * value);
    if (length == 0) return vector;
    final norm = math.sqrt(length);
    return [for (final value in vector) value / norm];
  }

  @override
  double similarity(ItemReport first, ItemReport second) {
    final firstVector = first.embedding ?? embedText(_searchText(first));
    final secondVector = second.embedding ?? embedText(_searchText(second));
    final semantic = _cosine(firstVector, secondVector);
    final category = first.category.toLowerCase() == second.category.toLowerCase()
        ? 1.0
        : 0.0;
    final color = first.color != null &&
            second.color != null &&
            first.color!.toLowerCase() == second.color!.toLowerCase()
        ? 1.0
        : 0.0;
    return (semantic * 0.65 + category * 0.25 + color * 0.10)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  @override
  String explainMatch(ItemReport first, ItemReport second) {
    final reasons = <String>[];
    if (first.category.toLowerCase() == second.category.toLowerCase()) {
      reasons.add('both reports are for a ${first.category}');
    }
    if (first.color != null &&
        second.color != null &&
        first.color!.toLowerCase() == second.color!.toLowerCase()) {
      reasons.add('both mention ${first.color!.toLowerCase()}');
    }
    final shared = _tokens(_searchText(first)).toSet().intersection(
      _tokens(_searchText(second)).toSet(),
    );
    if (shared.isNotEmpty) {
      reasons.add('the descriptions share ${shared.take(3).join(', ')}');
    }
    if (reasons.isEmpty) {
      return 'The reports have similar descriptions. Check the details before contacting the reporter.';
    }
    return '${_capitalize(reasons.join('; '))}. This is only a suggestion—confirm the item details with the reporter.';
  }

  String _searchText(ItemReport report) =>
      '${report.title} ${report.description} ${report.category} ${report.color ?? ''}';

  int _stableHash(String value) {
    var hash = 2166136261;
    for (final unit in value.codeUnits) {
      hash = ((hash ^ unit) * 16777619) & 0xFFFFFFFF;
    }
    return hash;
  }

  List<String> _tokens(String text) => text
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9 ]'), ' ')
      .split(RegExp(r'\s+'))
      .where((token) => token.length > 2 && !_ignoredWords.contains(token))
      .toList();

  double _cosine(List<double> first, List<double> second) {
    var dot = 0.0;
    for (var i = 0; i < _dimensions; i++) {
      dot += first[i] * second[i];
    }
    return dot.clamp(0.0, 1.0).toDouble();
  }

  String _capitalize(String value) =>
      value.isEmpty ? value : '${value[0].toUpperCase()}${value.substring(1)}';
}
