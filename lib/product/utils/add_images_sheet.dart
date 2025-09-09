import 'package:flutter/material.dart';
import 'package:kartal/kartal.dart';

import '../model/enums/photo_pick.dart';
import '../widget/column/photo_sheet_column.dart';

class AddImagesSheet {
  final BuildContext context;

  AddImagesSheet(this.context);

  Future<void> show(Future<void> Function(PickPhotos) onSelected) async {
    await showModalBottomSheet(
      context: context,
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: context.border.normalBorderRadius.topLeft)),
      builder: (context) {
        return PhotoSheetColumn(
          onSelected: (pickType) async {
            onSelected(pickType);
          },
        );
      },
    );
  }
}
