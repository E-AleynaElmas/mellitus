import 'package:flutter/material.dart';
import 'package:kartal/kartal.dart';

import '../utils/padding/page_padding.dart';
import '../utils/radius/general_radius.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown(
      {super.key,
      this.selectedItems,
      required this.titleText,
      required this.onChanged,
      required this.icon,
      required this.items,
      this.iconSize});
  final List<dynamic> items;
  //Liste içerindeki veriler model dosyamızdan ya da dinamik olarak verebiliriz.
  //We can give the data in the list from our model file or dynamically.
  final dynamic selectedItems;
  final IconData icon;
  final double? iconSize;
  final String titleText;
  final void Function(dynamic model) onChanged;

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  dynamic _selectedItems;

  @override
  void initState() {
    super.initState();
    _selectedItems = widget.selectedItems;
  }

  void _changeSelectItems(dynamic data) {
    setState(() {
      _selectedItems = data;
    });
    widget.onChanged(data);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const PagePadding.verticalLowSymmetric(),
      child: Container(
        width: context.sized.width,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const GeneralRadius.allLow(),
            boxShadow: [BoxShadow(blurRadius: 2, spreadRadius: 1, color: Colors.grey.withValues(alpha: 0.4))]),
        child: Row(
          children: [
            Padding(
              padding: const PagePadding.horizontalLowSymmetric(),
              child: Icon(widget.icon, color: context.general.colorScheme.onSurface, size: widget.iconSize ?? 20),
            ),
            SizedBox(
              height: 50,
              width: context.sized.width * .7,
              child: DropdownButton(
                  hint: Text(
                    widget.titleText,
                    style:
                        context.general.textTheme.titleMedium?.copyWith(color: context.general.colorScheme.onSurface),
                  ),
                  value: _selectedItems,
                  isExpanded: true,
                  underline: const SizedBox(),
                  onChanged: _changeSelectItems,
                  items: widget.items.map((e) {
                    return _dropdownMenuItem(e);
                  }).toList()),
            ),
          ],
        ),
      ),
    );
  }

  DropdownMenuItem<dynamic> _dropdownMenuItem(dynamic e) => DropdownMenuItem(
      value: e,
      child: Text(e.toString(),
          style: context.general.textTheme.titleMedium?.copyWith(color: context.general.colorScheme.onSurface)));
}
