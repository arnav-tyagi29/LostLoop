import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

abstract interface class AiService {
  Future<AiReportDraft> analyzePhoto({
    required ReportKind kind,
    required Uint8List imageBytes,
    required String mimeType,
    String? hint,
  });

  Future<AiReportDraft> assistDescription({
    required ReportKind kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
  });

  Future<List<double>> embedText(String text);

  Map<String, String> extractAttributes({
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
  });

  double similarity(ItemReport first, ItemReport second);

  Future<String> explainMatch(ItemReport first, ItemReport second);
}

class AiServiceFactory {
  const AiServiceFactory._();

  static AiService forSession(Session session) {
    final key =
        (session.passwords['geminiApiKey'] ??
                Platform.environment['GEMINI_API_KEY'] ??
                '')
            .trim();
    if (key.isEmpty) {
      return const MockAiService();
    }
    return GeminiAiService(
      apiKey: key,
      session: session,
      fallback: const MockAiService(),
    );
  }
}

/// Deterministic development implementation used when no model API key is set.
/// Also serves as a reliable fallback if an upstream AI provider call fails.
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
    'has',
    'have',
    'had',
    'near',
    'around',
    'lost',
    'found',
    'item',
  };

  static const _knownCategories = <String, List<String>>{
    'Bottle': ['bottle', 'flask', 'hydro', 'tumbler', 'thermos'],
    'Keys': ['key', 'keys', 'keychain', 'fob', 'lanyard'],
    'Wallet': ['wallet', 'purse', 'cardholder', 'billfold'],
    'Phone': ['phone', 'iphone', 'android', 'pixel', 'galaxy', 'mobile'],
    'Bag': ['bag', 'backpack', 'tote', 'satchel', 'duffel', 'purse'],
    'Audio': ['earbuds', 'airpods', 'headphones', 'buds', 'earphones'],
    'Eyewear': ['glasses', 'sunglasses', 'spectacles', 'frames'],
    'Accessories': ['watch', 'umbrella', 'ring', 'bracelet', 'hat', 'cap'],
    'ID & Cards': ['badge', 'card', 'passport', 'license', 'id'],
    'Electronics': ['laptop', 'tablet', 'ipad', 'charger', 'kindle', 'camera'],
  };

  static const _knownColors = [
    'black',
    'white',
    'navy',
    'blue',
    'red',
    'green',
    'forest',
    'silver',
    'gray',
    'grey',
    'gold',
    'brown',
    'tan',
    'pink',
    'purple',
    'yellow',
    'orange',
  ];

  static const _knownMaterials = [
    'stainless',
    'metal',
    'aluminum',
    'leather',
    'canvas',
    'plastic',
    'glass',
    'denim',
    'nylon',
    'silicone',
  ];

  @override
  Future<AiReportDraft> analyzePhoto({
    required ReportKind kind,
    required Uint8List imageBytes,
    required String mimeType,
    String? hint,
  }) async {
    final cleanHint = hint?.trim() ?? '';
    final inferredCategory = _inferCategory(cleanHint) ?? 'Personal item';
    final inferredColor = _inferColor(cleanHint);
    final formatLabel = _formatLabel(mimeType, imageBytes);
    final sizeKb = math.max(1, (imageBytes.length / 1024).round());

    final title = cleanHint.isNotEmpty
        ? _buildTitleFromHint(cleanHint, inferredColor, inferredCategory)
        : (inferredColor != null
              ? '${_capitalize(inferredColor)} ${inferredCategory.toLowerCase()}'
              : '${kind == ReportKind.lost ? 'Lost' : 'Found'} ${inferredCategory.toLowerCase()}');

    final descriptionParts = <String>[
      if (cleanHint.isNotEmpty)
        'Photo-assisted note: $cleanHint.'
      else
        'Uploaded $formatLabel photo (${sizeKb}KB) attached for visual identification.',
      if (inferredColor != null)
        'Primary visible color appears to be $inferredColor.',
      'Please add any distinctive marks, brand names, or contents to improve match accuracy.',
    ];

    final attributes = <String, String>{
      'source': 'photo_analysis_mock',
      'imageFormat': formatLabel,
      'color': ?inferredColor,
      'category': inferredCategory,
    };

    return AiReportDraft(
      suggestedTitle: _capitalize(title),
      suggestedDescription: descriptionParts.join(' '),
      suggestedCategory: inferredCategory,
      suggestedColor: inferredColor != null ? _capitalize(inferredColor) : null,
      attributes: attributes,
      disclaimer:
          'AI draft generated in local development mode—review and edit the details before publishing.',
    );
  }

  @override
  Future<AiReportDraft> assistDescription({
    required ReportKind kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
  }) async {
    final cleanTitle = title?.trim() ?? '';
    final cleanDescription = description?.trim() ?? '';
    final cleanLocation = locationLabel?.trim() ?? '';
    final combined = '$cleanTitle $cleanDescription ${category ?? ''}';

    final resolvedCategory = (category != null && category.trim().isNotEmpty)
        ? _capitalize(category.trim())
        : (_inferCategory(combined) ?? 'Personal item');

    final resolvedColor = (color != null && color.trim().isNotEmpty)
        ? _capitalize(color.trim())
        : _maybeCapitalize(_inferColor(combined));

    final suggestedTitle = cleanTitle.isNotEmpty
        ? _capitalize(cleanTitle)
        : [?resolvedColor, resolvedCategory.toLowerCase()].join(' ');

    final actionPhrase = kind == ReportKind.lost ? 'Lost' : 'Found';
    final locationClause = cleanLocation.isNotEmpty
        ? ' near $cleanLocation'
        : '';

    final detailSentence = cleanDescription.isNotEmpty
        ? _ensureSentence(cleanDescription)
        : 'Includes distinguishing everyday wear or markings that the owner can confirm.';

    final colorClause = resolvedColor != null
        ? ' Color: ${resolvedColor.toLowerCase()}.'
        : '';

    final suggestedDescription =
        '$actionPhrase ${suggestedTitle.toLowerCase()}$locationClause. $detailSentence$colorClause'
            .replaceAll(RegExp(r'\s+'), ' ')
            .trim();

    final attributes = extractAttributes(
      title: suggestedTitle,
      description: suggestedDescription,
      category: resolvedCategory,
      color: resolvedColor,
      locationLabel: cleanLocation.isEmpty ? null : cleanLocation,
    );

    return AiReportDraft(
      suggestedTitle: suggestedTitle,
      suggestedDescription: suggestedDescription,
      suggestedCategory: resolvedCategory,
      suggestedColor: resolvedColor,
      attributes: attributes,
      disclaimer:
          'AI-assisted wording suggestion—make sure all details accurately describe the item.',
    );
  }

  @override
  Future<List<double>> embedText(String text) async => _embedSync(text);

  List<double> _embedSync(String text) {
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
  Map<String, String> extractAttributes({
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
  }) {
    final combined = '$title $description $category ${color ?? ''}';
    final attrs = <String, String>{
      'category': category.trim(),
    };
    final detectedColor = (color != null && color.trim().isNotEmpty)
        ? color.trim().toLowerCase()
        : _inferColor(combined);
    if (detectedColor != null) {
      attrs['color'] = detectedColor;
    }
    final material = _inferMaterial(combined);
    if (material != null) {
      attrs['material'] = material;
    }
    if (locationLabel != null && locationLabel.trim().isNotEmpty) {
      attrs['area'] = locationLabel.trim();
    }
    return attrs;
  }

  @override
  double similarity(ItemReport first, ItemReport second) {
    final firstVector = first.embedding ?? _embedSync(_searchText(first));
    final secondVector = second.embedding ?? _embedSync(_searchText(second));
    final semantic = _cosine(firstVector, secondVector);

    final firstCategory = first.category.trim().toLowerCase();
    final secondCategory = second.category.trim().toLowerCase();
    final categoryScore = firstCategory == secondCategory
        ? 1.0
        : (_inferCategory(firstCategory) != null &&
              _inferCategory(firstCategory) == _inferCategory(secondCategory))
        ? 0.75
        : 0.0;

    final colorScore =
        first.color != null &&
            second.color != null &&
            first.color!.trim().toLowerCase() ==
                second.color!.trim().toLowerCase()
        ? 1.0
        : 0.0;

    final locationScore = _locationOverlap(
      first.locationLabel,
      second.locationLabel,
    );
    final timeScore = _timeProximity(first.occurredAt, second.occurredAt);

    final weighted =
        semantic * 0.55 +
        categoryScore * 0.22 +
        colorScore * 0.10 +
        locationScore * 0.08 +
        timeScore * 0.05;

    return weighted.clamp(0.0, 1.0).toDouble();
  }

  @override
  Future<String> explainMatch(ItemReport first, ItemReport second) async {
    final reasons = <String>[];
    if (first.category.trim().toLowerCase() ==
        second.category.trim().toLowerCase()) {
      reasons.add('both reports are for ${first.category.toLowerCase()}');
    }
    if (first.color != null &&
        second.color != null &&
        first.color!.trim().toLowerCase() ==
            second.color!.trim().toLowerCase()) {
      reasons.add('both mention ${first.color!.trim().toLowerCase()}');
    }
    if (_locationOverlap(first.locationLabel, second.locationLabel) > 0) {
      reasons.add('the locations overlap');
    }
    if (_timeProximity(first.occurredAt, second.occurredAt) >= 0.7) {
      reasons.add('they happened around the same time');
    }

    final shared = _tokens(_searchText(first)).toSet().intersection(
      _tokens(_searchText(second)).toSet(),
    );
    if (shared.isNotEmpty) {
      reasons.add('the descriptions share ${shared.take(3).join(', ')}');
    }
    if (reasons.isEmpty) {
      return 'The reports have similar descriptions. This is only a suggestion—confirm the item details with the reporter.';
    }
    return '${_capitalize(reasons.join('; '))}. This is only a suggestion—confirm the item details with the reporter.';
  }

  String _searchText(ItemReport report) =>
      '${report.title} ${report.description} ${report.category} ${report.color ?? ''} ${report.locationLabel ?? ''}';

  double _locationOverlap(String? first, String? second) {
    if (first == null || second == null) return 0.0;
    final a = _tokens(first).toSet();
    final b = _tokens(second).toSet();
    if (a.isEmpty || b.isEmpty) return 0.0;
    final shared = a.intersection(b).length;
    return (shared / math.min(a.length, b.length)).clamp(0.0, 1.0);
  }

  double _timeProximity(DateTime? first, DateTime? second) {
    if (first == null || second == null) return 0.0;
    final days = first.difference(second).inHours.abs() / 24.0;
    if (days <= 1) return 1.0;
    if (days <= 3) return 0.75;
    if (days <= 7) return 0.4;
    return 0.0;
  }

  String? _inferCategory(String text) {
    final lower = text.toLowerCase();
    for (final entry in _knownCategories.entries) {
      for (final keyword in entry.value) {
        if (lower.contains(keyword)) return entry.key;
      }
    }
    return null;
  }

  String? _inferColor(String text) {
    final tokens = _tokens(text);
    for (final color in _knownColors) {
      if (tokens.contains(color)) return color == 'grey' ? 'gray' : color;
    }
    return null;
  }

  String? _inferMaterial(String text) {
    final tokens = _tokens(text);
    for (final material in _knownMaterials) {
      if (tokens.contains(material)) return material;
    }
    return null;
  }

  String _buildTitleFromHint(
    String hint,
    String? color,
    String category,
  ) {
    final cleaned = hint.replaceAll(RegExp(r'\.[a-zA-Z0-9]{2,5}$'), '').trim();
    if (cleaned.split(RegExp(r'\s+')).length >= 2) {
      return cleaned;
    }
    if (color != null) {
      return '$color ${category.toLowerCase()}';
    }
    return cleaned.isEmpty ? category : cleaned;
  }

  String _formatLabel(String mimeType, Uint8List bytes) {
    if (bytes.length >= 8 &&
        bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4E &&
        bytes[3] == 0x47) {
      return 'PNG';
    }
    if (bytes.length >= 3 &&
        bytes[0] == 0xFF &&
        bytes[1] == 0xD8 &&
        bytes[2] == 0xFF) {
      return 'JPEG';
    }
    if (mimeType.contains('webp')) return 'WebP';
    if (mimeType.contains('png')) return 'PNG';
    return 'JPEG';
  }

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
    final len = math.min(first.length, second.length);
    if (len == 0) return 0.0;
    var dot = 0.0;
    for (var i = 0; i < len; i++) {
      dot += first[i] * second[i];
    }
    return dot.clamp(0.0, 1.0).toDouble();
  }

  String _ensureSentence(String value) {
    final trimmed = _capitalize(value.trim());
    if (trimmed.endsWith('.') ||
        trimmed.endsWith('!') ||
        trimmed.endsWith('?')) {
      return trimmed;
    }
    return '$trimmed.';
  }

  String? _maybeCapitalize(String? value) =>
      value == null ? null : _capitalize(value);

  String _capitalize(String value) =>
      value.isEmpty ? value : '${value[0].toUpperCase()}${value.substring(1)}';
}

/// Optional Gemini REST API adapter activated when `geminiApiKey` is configured
/// on the server (`passwords.yaml` or `SERVERPOD_PASSWORD_geminiApiKey` / `GEMINI_API_KEY`).
class GeminiAiService implements AiService {
  const GeminiAiService({
    required this.apiKey,
    required this.session,
    required this.fallback,
  });

  final String apiKey;
  final Session session;
  final MockAiService fallback;

  static const _generationModel = 'gemini-2.5-flash';
  static const _embeddingModel = 'text-embedding-004';

  @override
  Future<AiReportDraft> analyzePhoto({
    required ReportKind kind,
    required Uint8List imageBytes,
    required String mimeType,
    String? hint,
  }) async {
    try {
      final prompt =
          'You are helping someone file a ${kind.name} item report in a community lost-and-found app. '
          'Examine the photo${hint != null && hint.trim().isNotEmpty ? ' and user note "$hint"' : ''}. '
          'Return strict JSON with keys: '
          '"suggestedTitle" (concise item name), '
          '"suggestedDescription" (2-3 helpful identifying sentences without guessing private serial numbers), '
          '"suggestedCategory" (short 1-2 word category like Bottle, Keys, Wallet, Bag, Phone, Audio, Eyewear), '
          '"suggestedColor" (nullable string), '
          '"attributes" (object of short string key/value tags like material, brand, condition).';

      final jsonMap = await _generateJson([
        {
          'text': prompt,
        },
        {
          'inlineData': {
            'mimeType': mimeType,
            'data': base64Encode(imageBytes),
          },
        },
      ]);

      return _draftFromJson(
        jsonMap,
        disclaimer:
            'AI-generated photo draft—please review and verify all details before publishing.',
      );
    } catch (error, stackTrace) {
      session.log(
        'Gemini analyzePhoto failed; using fallback: $error',
        level: LogLevel.warning,
        exception: error,
        stackTrace: stackTrace,
      );
      return fallback.analyzePhoto(
        kind: kind,
        imageBytes: imageBytes,
        mimeType: mimeType,
        hint: hint,
      );
    }
  }

  @override
  Future<AiReportDraft> assistDescription({
    required ReportKind kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
  }) async {
    try {
      final prompt =
          'Improve this ${kind.name} item report draft for a lost-and-found app. '
          'Input -> title: "${title ?? ''}", description: "${description ?? ''}", '
          'category: "${category ?? ''}", color: "${color ?? ''}", location: "${locationLabel ?? ''}". '
          'Do not invent facts that were not implied. Return strict JSON with keys: '
          '"suggestedTitle", "suggestedDescription", "suggestedCategory", "suggestedColor" (nullable), '
          'and "attributes" (object of short string tags).';

      final jsonMap = await _generateJson([
        {'text': prompt},
      ]);

      return _draftFromJson(
        jsonMap,
        disclaimer:
            'AI-assisted description suggestion—confirm everything matches the real item.',
      );
    } catch (error, stackTrace) {
      session.log(
        'Gemini assistDescription failed; using fallback: $error',
        level: LogLevel.warning,
        exception: error,
        stackTrace: stackTrace,
      );
      return fallback.assistDescription(
        kind: kind,
        title: title,
        description: description,
        category: category,
        color: color,
        locationLabel: locationLabel,
      );
    }
  }

  @override
  Future<List<double>> embedText(String text) async {
    try {
      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$_embeddingModel:embedContent?key=$apiKey',
      );
      final response = await _postJson(uri, {
        'model': 'models/$_embeddingModel',
        'content': {
          'parts': [
            {'text': text},
          ],
        },
      });
      final values =
          (response['embedding'] as Map<String, dynamic>?)?['values'];
      if (values is List && values.isNotEmpty) {
        return values.map((e) => (e as num).toDouble()).toList();
      }
    } catch (error, stackTrace) {
      session.log(
        'Gemini embedText failed; using fallback: $error',
        level: LogLevel.warning,
        exception: error,
        stackTrace: stackTrace,
      );
    }
    return fallback.embedText(text);
  }

  @override
  Map<String, String> extractAttributes({
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
  }) => fallback.extractAttributes(
    title: title,
    description: description,
    category: category,
    color: color,
    locationLabel: locationLabel,
  );

  @override
  double similarity(ItemReport first, ItemReport second) =>
      fallback.similarity(first, second);

  @override
  Future<String> explainMatch(ItemReport first, ItemReport second) async {
    try {
      final prompt =
          'Briefly explain in 1-2 sentences why these two lost-and-found reports might match. '
          'Always remind the user that this is only a suggestion and not proof of ownership.\n'
          'Report A (${first.kind.name}): ${first.title} | ${first.category} | ${first.color ?? ''} | ${first.locationLabel ?? ''} | ${first.description}\n'
          'Report B (${second.kind.name}): ${second.title} | ${second.category} | ${second.color ?? ''} | ${second.locationLabel ?? ''} | ${second.description}';

      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$_generationModel:generateContent?key=$apiKey',
      );
      final response = await _postJson(uri, {
        'contents': [
          {
            'parts': [
              {'text': prompt},
            ],
          },
        ],
      });
      final text = _extractText(response)?.trim();
      if (text != null && text.isNotEmpty) {
        if (text.toLowerCase().contains('suggestion')) {
          return text;
        }
        return '$text This is only a suggestion—confirm the item details with the reporter.';
      }
    } catch (error, stackTrace) {
      session.log(
        'Gemini explainMatch failed; using fallback: $error',
        level: LogLevel.warning,
        exception: error,
        stackTrace: stackTrace,
      );
    }
    return fallback.explainMatch(first, second);
  }

  Future<Map<String, dynamic>> _generateJson(
    List<Map<String, dynamic>> parts,
  ) async {
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_generationModel:generateContent?key=$apiKey',
    );
    final response = await _postJson(uri, {
      'contents': [
        {'parts': parts},
      ],
      'generationConfig': {
        'responseMimeType': 'application/json',
      },
    });
    final text = _extractText(response);
    if (text == null || text.trim().isEmpty) {
      throw const FormatException('Empty Gemini response.');
    }
    return jsonDecode(text) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> _postJson(
    Uri uri,
    Map<String, dynamic> body,
  ) async {
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 12);
    try {
      final request = await client.postUrl(uri);
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(body));
      final response = await request.close();
      final raw = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('HTTP ${response.statusCode}: $raw', uri: uri);
      }
      return jsonDecode(raw) as Map<String, dynamic>;
    } finally {
      client.close();
    }
  }

  String? _extractText(Map<String, dynamic> response) {
    final candidates = response['candidates'];
    if (candidates is! List || candidates.isEmpty) return null;
    final content =
        (candidates.first as Map<String, dynamic>)['content']
            as Map<String, dynamic>?;
    final parts = content?['parts'];
    if (parts is! List || parts.isEmpty) return null;
    return (parts.first as Map<String, dynamic>)['text'] as String?;
  }

  AiReportDraft _draftFromJson(
    Map<String, dynamic> jsonMap, {
    required String disclaimer,
  }) {
    final rawAttrs = jsonMap['attributes'];
    final attrs = <String, String>{};
    if (rawAttrs is Map) {
      for (final entry in rawAttrs.entries) {
        if (entry.value != null) {
          attrs[entry.key.toString()] = entry.value.toString();
        }
      }
    }
    final color = jsonMap['suggestedColor']?.toString().trim();
    return AiReportDraft(
      suggestedTitle:
          jsonMap['suggestedTitle']?.toString().trim() ?? 'Found item',
      suggestedDescription:
          jsonMap['suggestedDescription']?.toString().trim() ?? '',
      suggestedCategory:
          jsonMap['suggestedCategory']?.toString().trim() ?? 'Personal item',
      suggestedColor: (color == null || color.isEmpty) ? null : color,
      attributes: attrs,
      disclaimer: disclaimer,
    );
  }
}
