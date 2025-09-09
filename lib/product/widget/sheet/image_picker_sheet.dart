import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kartal/kartal.dart';

class ImagePickerSheet extends StatelessWidget {
  const ImagePickerSheet({super.key, required this.picker});
  final ImagePicker picker;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.photo),
          title: const Text('Fotoğraf Seç'),
          onTap: () async {
            final result = await picker.pickImage(source: ImageSource.gallery);
            Navigator.pop(context, result);
          },
        ),
        context.sized.emptySizedHeightBoxHigh
      ],
    );
  }
}
