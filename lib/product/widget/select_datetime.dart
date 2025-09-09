import 'package:flutter/material.dart';
import 'package:kartal/kartal.dart';

import '../utils/padding/page_padding.dart';
import '../utils/radius/general_radius.dart';

Widget defaultDateTime(BuildContext context, {required TextEditingController controller, required IconData icon}) {
  return Padding(
    padding: const PagePadding.verticalLowSymmetric(),
    child: Container(
        height: 50,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const GeneralRadius.allLow(),
            boxShadow: [BoxShadow(blurRadius: 2, spreadRadius: 1, color: Colors.grey.withValues(alpha: 0.4))]),
        child: Row(
          children: [
            Icon(icon, color: context.general.colorScheme.onSurface),
            context.sized.emptySizedHeightBoxLow,
            context.sized.emptySizedHeightBoxLow,
            Text(controller.text.isEmpty ? '${DateTime.now().hour} : ${DateTime.now().minute}' : controller.text,
                style: context.general.textTheme.titleSmall)
          ],
        )),
  );
}
