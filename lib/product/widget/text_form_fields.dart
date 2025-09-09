import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kartal/kartal.dart';

import '../../core/constants/text_constants.dart';
import '../utils/padding/page_padding.dart';
import '../utils/radius/general_radius.dart';

Widget emailTextField(BuildContext context, {required controller}) {
  return Container(
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const GeneralRadius.allLow(),
        boxShadow: [BoxShadow(blurRadius: 2, spreadRadius: 1, color: Colors.grey.withValues(alpha: 0.4))]),
    child: TextFormField(
      validator: (value) => (value ?? '').ext.isValidEmail ? null : TextConstants.instance.validateMailError,
      cursorColor: Theme.of(context).colorScheme.onSecondary,
      keyboardType: TextInputType.emailAddress,
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.person, color: context.general.colorScheme.onSurface),
        hintText: TextConstants.instance.email,
        contentPadding: const EdgeInsets.all(10),
      ),
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.deny(RegExp(r'\ ')),
      ],
    ),
  );
}

Widget passwordTextField(BuildContext context,
    {required String text, required controller, required viewModel, required String? validate}) {
  return Container(
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const GeneralRadius.allLow(),
        boxShadow: [BoxShadow(blurRadius: 2, spreadRadius: 1, color: Colors.grey.withValues(alpha: 0.4))]),
    child: TextFormField(
      validator: (value) => validate,
      cursorColor: Theme.of(context).colorScheme.onSurface,
      controller: controller,
      keyboardType: TextInputType.visiblePassword,
      autovalidateMode: AutovalidateMode.onUserInteraction,

      decoration: InputDecoration(
        prefixIcon: Icon(Icons.lock, color: context.general.colorScheme.onSurface),
        hintText: text,
        contentPadding: const EdgeInsets.all(10),
        // suffixIcon: IconButton(
        //     // icon: Icon(
        //     //   viewModel.showPassword ? Icons.visibility_off : Icons.visibility,
        //     // ),
        //     // onPressed: () {
        //     //   viewModel.toggleShowPassword();
        //     // },
        //     ),
      ),
      // obscureText: viewModel.showPassword,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.deny(RegExp(r'\ ')),
      ],
    ),
  );
}

Widget defaultTextField(BuildContext context,
    {required TextEditingController controller,
    required IconData icon,
    required String text,
    required TextInputType type}) {
  return Padding(
    padding: const PagePadding.verticalLowSymmetric(),
    child: Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const GeneralRadius.allLow(),
          boxShadow: [BoxShadow(blurRadius: 2, spreadRadius: 1, color: Colors.grey.withValues(alpha: 0.4))]),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Bu kısım boş bırakılamaz.';
          }
          return null;
        },
        cursorColor: Theme.of(context).colorScheme.onSecondary,
        keyboardType: type,
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: context.general.colorScheme.onSurface),
          hintText: text,
          contentPadding: const EdgeInsets.all(10),
        ),
      ),
    ),
  );
}
