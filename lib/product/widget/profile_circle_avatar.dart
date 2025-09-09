import 'package:flutter/material.dart';
import 'package:kartal/kartal.dart';

class ProfileCircleAvatar extends StatelessWidget {
  const ProfileCircleAvatar({super.key, this.color, this.backgroundImage, this.child});
  final Color? color;
  final Widget? child;
  final ImageProvider<Object>? backgroundImage;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
        backgroundColor: color ?? context.general.colorScheme.onSecondary,
        radius: context.sized.dynamicWidth(0.2),
        backgroundImage: backgroundImage ?? const AssetImage('assets/icon/default_user.jpeg'));
  }
}
