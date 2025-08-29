import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  final void Function(File image) onPhotoSelectionne;

  const ImagePrise({super.key, required this.onPhotoSelectionne});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  Future<void> _prendrePhoto() async {
    final picker = ImagePicker();
    final photoPrise = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoPrise == null) return;

    final imageFile = File(photoPrise.path);

    setState(() {
      _photoSelectionnee = imageFile;
    });

    widget.onPhotoSelectionne(imageFile);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_photoSelectionnee != null)
          GestureDetector(
            onTap: _prendrePhoto,
            child: Image.file(
              _photoSelectionnee!,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          )
        else
          TextButton.icon(
            icon: const Icon(Icons.camera),
            label: const Text("Prendre photo"),
            onPressed: _prendrePhoto,
          ),
      ],
    );
  }
}
