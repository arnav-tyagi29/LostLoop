// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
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
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _category = TextEditingController();
  final _color = TextEditingController();
  final _location = TextEditingController();
  PlatformFile? _photo;
  bool _saving = false;

  bool get _isLost => widget.kind == ReportKind.lost;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _category.dispose();
    _color.dispose();
    _location.dispose();
    super.dispose();
  }

  Future<void> _choosePhoto() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true,
        allowMultiple: false,
      );
      if (result == null || result.files.isEmpty) return;
      final file = result.files.single;
      if (file.bytes == null) {
        throw StateError('Could not read that image. Please choose another.');
      }
      setState(() => _photo = file);
    } catch (error) {
      _showError(error);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      String? photoPath;
      if (_photo != null) {
        final extension = (_photo!.extension ?? 'jpg').toLowerCase();
        final target = await client.report.getUploadTarget(extension);
        final uploader = FileUploader(target.uploadDescription);
        final uploaded = await uploader.uploadByteData(
          ByteData.sublistView(Uint8List.fromList(_photo!.bytes!)),
        );
        if (!uploaded) throw StateError('Photo upload failed. Try again.');
        photoPath = target.path;
      }
      await client.report.create(
        kind: widget.kind,
        title: _title.text,
        description: _description.text,
        category: _category.text,
        color: _color.text,
        locationLabel: _location.text,
        photoPath: photoPath,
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
                const SizedBox(height: 22),
                _field(_title, 'Item name', 'e.g. Blue water bottle'),
                const SizedBox(height: 13),
                _field(
                  _description,
                  'Description',
                  'Add identifying details, marks, or what was inside.',
                  maxLines: 4,
                  minLength: 8,
                ),
                const SizedBox(height: 13),
                _field(_category, 'Category', 'e.g. Bottle, keys, bag'),
                const SizedBox(height: 13),
                _field(_color, 'Color (optional)', 'e.g. Navy blue'),
                const SizedBox(height: 13),
                _field(
                  _location,
                  _isLost
                      ? 'Where was it last seen?'
                      : 'Where did you find it?',
                  'A nearby place or area',
                ),
                const SizedBox(height: 17),
                OutlinedButton.icon(
                  onPressed: _saving ? null : _choosePhoto,
                  icon: Icon(
                    _photo == null
                        ? Icons.add_a_photo_outlined
                        : Icons.check_circle_outline_rounded,
                  ),
                  label: Text(_photo?.name ?? 'Add a photo (optional)'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
                const SizedBox(height: 22),
                FilledButton.icon(
                  onPressed: _saving ? null : _save,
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

  Widget _field(
    TextEditingController controller,
    String label,
    String hint, {
    int maxLines = 1,
    int minLength = 1,
  }) => TextFormField(
    controller: controller,
    maxLines: maxLines,
    textCapitalization: TextCapitalization.sentences,
    decoration: InputDecoration(labelText: label, hintText: hint),
    validator: (value) {
      if (minLength > 1 && (value?.trim().length ?? 0) < minLength) {
        return 'Add at least $minLength characters.';
      }
      if (label != 'Color (optional)' &&
          label != 'Where was it last seen?' &&
          label != 'Where did you find it?' &&
          (value?.trim().isEmpty ?? true)) {
        return 'This field is required.';
      }
      return null;
    },
  );
}
