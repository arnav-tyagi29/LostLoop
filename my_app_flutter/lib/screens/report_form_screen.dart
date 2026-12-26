// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';

class ReportFormScreen extends StatefulWidget {
  const ReportFormScreen({super.key, required this.kind});

  final ReportKind kind;

  @override
  State<ReportFormScreen> createState() => _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  static const _quickCategories = [
    'Bottle',
    'Keys',
    'Wallet',
    'Bag',
    'Phone',
    'Audio',
    'Eyewear',
    'Accessories',
  ];

  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _category = TextEditingController();
  final _color = TextEditingController();
  final _location = TextEditingController();
  final _proofDetail = TextEditingController();
  final _questions = List.generate(3, (_) => TextEditingController());
  final _answers = List.generate(3, (_) => TextEditingController());

  PlatformFile? _photo;
  Uint8List? _photoBytes;
  String? _uploadedPhotoPath;
  DateTime? _occurredAt;
  Map<String, String>? _aiAttributes;
  String? _aiDisclaimer;

  bool _saving = false;
  bool _analyzingPhoto = false;
  bool _assistingText = false;

  bool get _isLost => widget.kind == ReportKind.lost;
  bool get _busy => _saving || _analyzingPhoto || _assistingText;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _category.dispose();
    _color.dispose();
    _location.dispose();
    _proofDetail.dispose();
    for (final controller in [..._questions, ..._answers]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _choosePhoto() async {
    try {
      final file = await FilePicker.pickFile(type: FileType.image);
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (bytes.isEmpty) {
        throw StateError('Could not read that image. Please choose another.');
      }
      setState(() {
        _photo = file;
        _photoBytes = bytes;
        _uploadedPhotoPath = null;
      });
    } catch (error) {
      _showError(error);
    }
  }

  void _removePhoto() {
    setState(() {
      _photo = null;
      _photoBytes = null;
      _uploadedPhotoPath = null;
    });
  }

  Future<String> _ensurePhotoUploaded() async {
    if (_uploadedPhotoPath != null) return _uploadedPhotoPath!;
    final file = _photo;
    final bytes = _photoBytes;
    if (file == null || bytes == null) {
      throw StateError('Choose a photo first.');
    }
    final extension = (file.extension ?? 'jpg').toLowerCase();
    final target = await client.report.getUploadTarget(extension);
    final uploader = FileUploader(target.uploadDescription);
    final uploaded = await uploader.uploadByteData(ByteData.sublistView(bytes));
    if (!uploaded) throw StateError('Photo upload failed. Try again.');
    _uploadedPhotoPath = target.path;
    return target.path;
  }

  Future<void> _analyzePhoto() async {
    if (_photo == null || _photoBytes == null) return;
    setState(() => _analyzingPhoto = true);
    try {
      final path = await _ensurePhotoUploaded();
      final hint = _title.text.trim().isNotEmpty
          ? _title.text.trim()
          : _description.text.trim();
      final draft = await client.report.analyzeUploadedPhoto(
        kind: widget.kind,
        photoPath: path,
        hint: hint.isEmpty ? null : hint,
      );
      if (!mounted) return;
      _applyDraft(draft);
    } catch (error) {
      _showError(error);
    } finally {
      if (mounted) setState(() => _analyzingPhoto = false);
    }
  }

  Future<void> _assistDescription() async {
    setState(() => _assistingText = true);
    try {
      final draft = await client.report.assistDraft(
        kind: widget.kind,
        title: _title.text,
        description: _description.text,
        category: _category.text,
        color: _color.text,
        locationLabel: _location.text,
      );
      if (!mounted) return;
      _applyDraft(draft, overwriteExisting: true);
    } catch (error) {
      _showError(error);
    } finally {
      if (mounted) setState(() => _assistingText = false);
    }
  }

  void _applyDraft(AiReportDraft draft, {bool overwriteExisting = false}) {
    setState(() {
      if (overwriteExisting || _title.text.trim().isEmpty) {
        _title.text = draft.suggestedTitle;
      }
      if (overwriteExisting || _description.text.trim().isEmpty) {
        _description.text = draft.suggestedDescription;
      }
      if (overwriteExisting || _category.text.trim().isEmpty) {
        _category.text = draft.suggestedCategory;
      }
      if ((overwriteExisting || _color.text.trim().isEmpty) &&
          draft.suggestedColor != null) {
        _color.text = draft.suggestedColor!;
      }
      _aiAttributes = draft.attributes;
      _aiDisclaimer = draft.disclaimer;
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _occurredAt ?? now,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
    );
    if (picked != null && mounted) {
      setState(() => _occurredAt = picked);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final questions = <VerificationQuestion>[];
    if (!_isLost) {
      for (var i = 0; i < 3; i++) {
        final q = _questions[i].text.trim();
        final a = _answers[i].text.trim();
        if (q.isEmpty && a.isEmpty) continue;
        if (q.isEmpty || a.isEmpty) {
          _showError('Enter both a question and its expected answer.');
          return;
        }
        questions.add(VerificationQuestion(question: q, expectedAnswer: a));
      }
    }
    setState(() => _saving = true);
    try {
      String? photoPath;
      if (_photo != null && _photoBytes != null) {
        photoPath = await _ensurePhotoUploaded();
      }
      await client.report.create(
        kind: widget.kind,
        title: _title.text,
        description: _description.text,
        category: _category.text,
        color: _color.text,
        locationLabel: _location.text,
        occurredAt: _occurredAt,
        photoPath: photoPath,
        proofDetail: _proofDetail.text,
        aiAttributes: _aiAttributes,
        verificationQuestions: questions,
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      _showError(error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showError(Object error) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error.toString().replaceFirst('Exception: ', ''))),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(_isLost ? 'Report a lost item' : 'Report a found item'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 32),
              children: [
                Text(
                  _isLost ? 'Let’s get it back.' : 'Help it find its way home.',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Share clear details. LostLoop compares reports and suggests possible matches.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 20),
                _buildPhotoSection(context),
                if (_aiDisclaimer != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECEFE7),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _aiDisclaimer!,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                _field(_title, 'Item name', 'e.g. Blue water bottle'),
                const SizedBox(height: 13),
                _field(
                  _description,
                  'Description',
                  'Add identifying details, marks, or what was inside.',
                  maxLines: 4,
                  minLength: 8,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _busy ? null : _assistDescription,
                    icon: _assistingText
                        ? const SizedBox.square(
                            dimension: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.auto_awesome_rounded, size: 17),
                    label: Text(
                      _assistingText
                          ? 'Improving wording…'
                          : 'AI improve description',
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                _field(_category, 'Category', 'e.g. Bottle, keys, bag'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final category in _quickCategories)
                      ActionChip(
                        label: Text(category),
                        onPressed: _busy
                            ? null
                            : () => setState(() => _category.text = category),
                      ),
                  ],
                ),
                const SizedBox(height: 13),
                _field(
                  _color,
                  'Color (optional)',
                  'e.g. Navy blue',
                  required: false,
                ),
                const SizedBox(height: 13),
                _field(
                  _location,
                  _isLost
                      ? 'Where was it last seen?'
                      : 'Where did you find it?',
                  'A nearby place or area',
                  required: false,
                ),
                const SizedBox(height: 13),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _pickDate,
                  icon: const Icon(Icons.calendar_today_outlined, size: 18),
                  label: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _occurredAt == null
                              ? (_isLost
                                    ? 'When was it lost? (optional)'
                                    : 'When was it found? (optional)')
                              : '${_isLost ? 'Lost on' : 'Found on'} ${_formatDate(_occurredAt!)}',
                        ),
                      ),
                      if (_occurredAt != null)
                        IconButton(
                          tooltip: 'Clear date',
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () => setState(() => _occurredAt = null),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
                const SizedBox(height: 13),
                _field(
                  _proofDetail,
                  'Private verification detail (optional)',
                  'Only shown to you (e.g. hidden sticker, lock screen, initials)',
                  maxLines: 2,
                  required: false,
                ),
                if (!_isLost) ...[
                  const SizedBox(height: 18),
                  Text(
                    'Private verification questions',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Text(
                    'Optional. Add up to three questions about details you kept out of the public description.',
                  ),
                  for (var i = 0; i < 3; i++) ...[
                    const SizedBox(height: 10),
                    TextField(
                      controller: _questions[i],
                      maxLength: 200,
                      decoration: InputDecoration(
                        labelText: 'Question ${i + 1}',
                      ),
                    ),
                    TextField(
                      controller: _answers[i],
                      maxLength: 200,
                      decoration: const InputDecoration(
                        labelText: 'Expected answer (private)',
                      ),
                    ),
                  ],
                ],
                const SizedBox(height: 22),
                FilledButton.icon(
                  onPressed: _busy ? null : _save,
                  icon: _saving
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.publish_rounded),
                  label: Text(_saving ? 'Saving report…' : 'Publish report'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoSection(BuildContext context) {
    if (_photoBytes == null) {
      return OutlinedButton.icon(
        onPressed: _busy ? null : _choosePhoto,
        icon: const Icon(Icons.add_a_photo_outlined),
        label: const Text('Add a photo (optional)'),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE8E6DF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  _photoBytes!,
                  width: 72,
                  height: 72,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _photo?.name ?? 'Selected photo',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Let AI suggest a title, category, and description from this photo.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Remove photo',
                onPressed: _busy ? null : _removePhoto,
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _analyzePhoto,
                icon: _analyzingPhoto
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.auto_awesome_rounded, size: 17),
                label: Text(
                  _analyzingPhoto ? 'Analyzing photo…' : 'AI fill from photo',
                ),
              ),
              OutlinedButton.icon(
                onPressed: _busy ? null : _choosePhoto,
                icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                label: const Text('Change photo'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    String hint, {
    int maxLines = 1,
    int minLength = 1,
    bool required = true,
  }) => TextFormField(
    controller: controller,
    maxLines: maxLines,
    textCapitalization: TextCapitalization.sentences,
    decoration: InputDecoration(labelText: label, hintText: hint),
    validator: (value) {
      if (!required) return null;
      if (minLength > 1 && (value?.trim().length ?? 0) < minLength) {
        return 'Add at least $minLength characters.';
      }
      if (value?.trim().isEmpty ?? true) {
        return 'This field is required.';
      }
      return null;
    },
  );
}
