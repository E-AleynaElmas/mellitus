import 'package:flutter/material.dart';
import 'package:kartal/kartal.dart';

import '../../model/enums/photo_pick.dart';

class PhotoSheetColumn extends StatelessWidget {
  const PhotoSheetColumn({super.key, required this.onSelected});
  final Future<void> Function(PickPhotos pickType) onSelected;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          context.sized.emptySizedHeightBoxLow,
          Divider(
              color: context.general.colorScheme.onSurface,
              indent: context.sized.dynamicWidth(0.4),
              endIndent: context.sized.dynamicWidth(0.4),
              height: 2,
              thickness: 2),
          ListTile(
            leading: Icon(Icons.camera_alt_outlined, size: context.sized.dynamicWidth(0.06)),
            title: const Text('Kameradan Çek'),
            onTap: () => onSelected(PickPhotos.camera),
          ),
          ListTile(
            leading: Icon(Icons.photo_outlined, size: context.sized.dynamicWidth(0.06)),
            title: const Text('Galeriden Seç'),
            onTap: () => onSelected(PickPhotos.gallery),
          ),
        ],
      ),
    );
  }
}
