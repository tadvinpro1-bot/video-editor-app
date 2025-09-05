import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../../core/localization.dart';

class NewProjectScreen extends StatefulWidget {
  const NewProjectScreen({super.key});

  @override
  State<NewProjectScreen> createState() => _NewProjectScreenState();
}

class _NewProjectScreenState extends State<NewProjectScreen> {
  String? selectedPath;

  Future<void> pickMedia() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: false,
    );
    if (res != null && res.files.isNotEmpty) {
      setState(() => selectedPath = res.files.single.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    return Scaffold(
      appBar: AppBar(title: Text(t('new_project'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton.icon(
              onPressed: pickMedia,
              icon: const Icon(Icons.video_library_outlined),
              label: Text(t('import_media')),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: رفتن به صفحه ضبط
              },
              icon: const Icon(Icons.videocam_outlined),
              label: Text(t('record')),
            ),
            const SizedBox(height: 24),
            if (selectedPath != null)
              Text('مسیر فایل انتخاب‌شده:\n$selectedPath'),
          ],
        ),
      ),
    );
  }
}
