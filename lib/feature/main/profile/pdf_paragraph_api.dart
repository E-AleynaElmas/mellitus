import 'dart:io';

import 'package:flutter/services.dart';
import 'package:mellitus/feature/main/measurement/model/measurement_model.dart';
import 'package:mellitus/feature/main/profile/pdf_api.dart';
import 'package:mellitus/product/service/user_state.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:provider/provider.dart';

class PdfParagraphApi {
  static Future<File> generate(contextParam) async {
    final pdf = Document();
    List<MeasurementModel> measurementList = [
      MeasurementModel(170, DateTime(2022, 04, 12)),
      MeasurementModel(
        147,
        DateTime(2022, 06, 13),
      )
    ];
    pdf.addPage(
      MultiPage(
        theme: ThemeData.withFont(base: Font.ttf(await rootBundle.load("assets/fonts/OpenSans-Regular.ttf"))),
        build: (context) => <Widget>[
          buildCustomHeader(),
          SizedBox(height: 0.5 * PdfPageFormat.cm),
          Bullet(
              text: 'İsim-Soyisim: ${Provider.of<UserProvider>(contextParam, listen: false).currentUser?.name}',
              style: const TextStyle(fontSize: 14)),
          Bullet(
              text: 'Yaş: ${Provider.of<UserProvider>(contextParam, listen: false).currentUser?.age}',
              style: const TextStyle(fontSize: 14)),
          Bullet(
              text:
                  'Boy - Kilo: ${Provider.of<UserProvider>(contextParam, listen: false).currentUser?.height} - ${Provider.of<UserProvider>(contextParam, listen: false).currentUser?.weight}',
              style: const TextStyle(fontSize: 14)),
          Header(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text('Kullanilan Ilaçlar', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
          Provider.of<UserProvider>(contextParam, listen: false).currentUser?.usedDrags != null
              ? TableHelper.fromTextArray(cellAlignment: Alignment.centerLeft, context: context, data: <List<Object>>[
                  <String>['Ilaç Adi', 'Mg', 'Ilacin Alindigi Saat'],
                  Provider.of<UserProvider>(contextParam, listen: false)
                          .currentUser
                          ?.usedDrags
                          ?.map((user) => [
                                user.drugName.toString(),
                                user.mg.toString(),
                                user.drugTime.toString().split(",")[0].toString()
                              ])
                          .toList() ??
                      []
                ])
              : Bullet(text: '-'),
          SizedBox(height: 25),
          Header(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text('Seker Sonuclari', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
          TableHelper.fromTextArray(context: context, data: <List<String>>[
            <String>['Gün', 'Ölçüm Sonucu'],
            ...measurementList
                .map((measurement) =>
                    [measurement.measurementValue.toString(), measurement.dateTime.toString().split(' ')[0]])
                
          ]),
        ],
        footer: (context) {
          final text = '${context.pageNumber}/${context.pagesCount}';

          return Container(
            alignment: Alignment.centerRight,
            margin: const EdgeInsets.only(top: 1 * PdfPageFormat.cm),
            child: Text(text, style: const TextStyle(color: PdfColors.black)),
          );
        },
      ),
    );
    return PdfApi.saveDocument(name: 'mellitus_sonuclarim.pdf', pdf: pdf);
  }

  static Widget buildCustomHeader() {
    return Container(
      padding: const EdgeInsets.only(bottom: 3 * PdfPageFormat.mm),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2, color: PdfColors.blue))),
      child: Row(
        children: [
          SizedBox(width: 0.5 * PdfPageFormat.cm),
        ],
      ),
    );
  }
}
