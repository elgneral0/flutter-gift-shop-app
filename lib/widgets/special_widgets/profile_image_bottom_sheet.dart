import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../default_widgets/default_button.dart';

class ProfileImageBottomSheet extends StatefulWidget {
  const ProfileImageBottomSheet({
    super.key,
    this.imagePath,
    this.onImagePicked,
  });

  final String? imagePath;
  final ValueChanged<String?>? onImagePicked;

  static Future<String?> show(
    BuildContext context, {
    String? imagePath,
    ValueChanged<String?>? onImagePicked,
  }) {
    return showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (BuildContext context) {
        return ProfileImageBottomSheet(
          imagePath: imagePath,
          onImagePicked: onImagePicked,
        );
      },
    );
  }

  @override
  State<ProfileImageBottomSheet> createState() =>
      _ProfileImageBottomSheetState();
}

class _ProfileImageBottomSheetState extends State<ProfileImageBottomSheet> {
  late final ImagePicker _picker;
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    _picker = ImagePicker();
    _imagePath = widget.imagePath;
  }

  @override
  Widget build(BuildContext context) {
    final String? fileName = _extractFileName(_imagePath);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 12,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Profile Image',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Image preview remains a placeholder container until real network images are added.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Container(
              height: 120,
              width: double.infinity,
              color: Colors.grey.shade300,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Icon(Icons.person_outline, size: 32),
                  const SizedBox(height: 8),
                  Text(
                    fileName == null ? 'No image selected' : 'Selected: $fileName',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            DefaultButton(
              text: 'View Profile Image',
              icon: Icons.visibility_outlined,
              isOutlined: true,
              onPressed: () => _showPreviewDialog(context, fileName),
            ),
            const SizedBox(height: 12),
            DefaultButton(
              text: 'Change From Gallery',
              icon: Icons.photo_library_outlined,
              onPressed: () => _pickImage(ImageSource.gallery),
            ),
            const SizedBox(height: 12),
            DefaultButton(
              text: 'Change From Camera',
              icon: Icons.photo_camera_outlined,
              isOutlined: true,
              onPressed: () => _pickImage(ImageSource.camera),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? file = await _picker.pickImage(source: source);
    if (!mounted || file == null) {
      return;
    }

    setState(() {
      _imagePath = file.path;
    });

    widget.onImagePicked?.call(file.path);
    Navigator.of(context).pop(file.path);
  }

  Future<void> _showPreviewDialog(BuildContext context, String? fileName) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Profile Image Preview'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                height: 120,
                width: double.infinity,
                color: Colors.grey.shade300,
                alignment: Alignment.center,
                child: const Icon(Icons.person_outline, size: 32),
              ),
              const SizedBox(height: 12),
              Text(fileName == null ? 'No image selected yet.' : 'Selected: $fileName'),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  String? _extractFileName(String? imagePath) {
    if (imagePath == null || imagePath.isEmpty) {
      return null;
    }

    final List<String> parts = imagePath.split(RegExp(r'[\\/]'));
    return parts.isEmpty ? imagePath : parts.last;
  }
}
