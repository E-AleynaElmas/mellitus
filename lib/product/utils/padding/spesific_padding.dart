import 'package:flutter/rendering.dart';

import '../size/widget_size.dart';

class SpesificPadding extends EdgeInsets {
  const SpesificPadding.all(super.value) : super.all();

  const SpesificPadding.allSocialButton() : super.all(WidgetSizes.spacingXxs);
}
