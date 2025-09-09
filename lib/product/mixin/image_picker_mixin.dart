import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kartal/kartal.dart';

import '../widget/sheet/image_picker_sheet.dart';

mixin ImagePickerMixin {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> showImagePickers(BuildContext context) async {
    final result = await showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: context.border.lowBorderRadius),
      builder: (context) {
        return ImagePickerSheet(picker: _picker);
      },
    );

    return result;
  }
}
