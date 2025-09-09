import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:kartal/kartal.dart';

import '../../../../product/utils/padding/page_padding.dart';

@RoutePage()
class DiabetInformationsDetailView extends StatelessWidget {
  const DiabetInformationsDetailView({super.key, required this.title, required this.details});
  final String title;
  final List details;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Padding(
          padding: const PagePadding.all(),
          child: ListView.builder(
              itemCount: details.length,
              itemBuilder: ((context, index) {
                return Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 5),
                  child: Text(
                    details[index],
                    style: context.general.textTheme.titleSmall?.copyWith(
                        fontWeight: details[index].toString().endsWith('?') ? FontWeight.bold : FontWeight.normal),
                  ),
                );
              })),
        ));
  }
}
