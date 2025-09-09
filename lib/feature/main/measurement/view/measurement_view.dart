import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import '../../../../product/mixin/date_mixin.dart';
import '../../../../product/widget/loading_animation.dart';
import '../../../../core/navigation/router.dart';
import '../cubit/measurement_cubit.dart';
import '../../../../core/constants/image_constants.dart';
import '../../../../product/utils/padding/page_padding.dart';
import '../../../../product/utils/radius/general_radius.dart';

@RoutePage()
class MeasurementView extends StatelessWidget with DateMixin {
  const MeasurementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
            padding: const PagePadding.horizontalSymmetric(),
            child: BlocProvider(
              create: (context) => MeasurementCubit(),
              child: BlocConsumer<MeasurementCubit, MeasurementState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is MeasurementInitial) {
                      context.read<MeasurementCubit>().fetchMeasurementData(context);
                      return const LoadingAnimation();
                    } else {
                      return SingleChildScrollView(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          context.sized.emptySizedHeightBoxHigh,
                          _measurementOptions(context),
                          context.sized.emptySizedHeightBoxLow3x,
                          Text(
                              context.read<MeasurementCubit>().fetchList7.isNotEmpty
                                  ? readTimestamp(context.read<MeasurementCubit>().fetchList7.last.dateTime)
                                  : 'Ölçüm Yapınız',
                              style: context.general.textTheme.headlineMedium),
                          context.sized.emptySizedHeightBoxLow3x,
                          InkWell(
                            onTap: () {
                              context.read<MeasurementCubit>().fetchMeasurementData(context);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: context.sized.width,
                              height: 80,
                              decoration: BoxDecoration(
                                color: context.general.colorScheme.onSecondary.withValues(alpha: 0.7),
                                borderRadius: const GeneralRadius.allLow(),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                      context.read<MeasurementCubit>().fetchList7.isNotEmpty
                                          ? context.read<MeasurementCubit>().fetchList7.last.measurementValue.toString()
                                          : '- ',
                                      style: context.general.textTheme.headlineLarge
                                          ?.copyWith(color: Colors.white, letterSpacing: 0.6)),
                                  context.sized.emptySizedHeightBoxLow3x,
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Text('mg',
                                          style: context.general.textTheme.titleMedium
                                              ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                                      Container(width: 40, height: 2, color: Colors.white),
                                      Text('dL',
                                          style: context.general.textTheme.titleMedium
                                              ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          context.sized.emptySizedHeightBoxLow3x,
                          Text('Ortalamalarım', style: context.general.textTheme.headlineMedium),
                          context.sized.emptySizedHeightBoxLow3x,
                          SizedBox(
                            width: context.sized.width * .9,
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: const GeneralRadius.allLow(),
                                  boxShadow: [
                                    BoxShadow(blurRadius: 2, color: context.general.colorScheme.onSecondary)
                                  ]),
                              child: _analysisOldResults(context, context.read<MeasurementCubit>()),
                            ),
                          ),
                          context.sized.emptySizedHeightBoxLow3x,
                        ]),
                      );
                    }
                  }),
            )));
  }

  DataTable _analysisOldResults(context, cubit) {
    return DataTable(
      columns: const <DataColumn>[
        DataColumn(label: Text('Tarih')),
        DataColumn(label: Text('Ölçüm')),
        DataColumn(label: Text('Ortalama')),
      ],
      rows: <DataRow>[
        DataRow(
          cells: <DataCell>[
            const DataCell(Text('Son 7 Gün', style: TextStyle(fontSize: 13))),
            DataCell(Text(cubit.fetchList7.length.toString(), style: const TextStyle(fontSize: 13))),
            DataCell(Text(cubit.calculateMeanValue(cubit.fetchList7).toString(), style: const TextStyle(fontSize: 13))),
          ],
        ),
        DataRow(
          cells: <DataCell>[
            const DataCell(Text('Son 14 Gün', style: TextStyle(fontSize: 13))),
            DataCell(Text(cubit.fetchList14.length.toString(), style: const TextStyle(fontSize: 13))),
            DataCell(
                Text(cubit.calculateMeanValue(cubit.fetchList14).toString(), style: const TextStyle(fontSize: 13))),
          ],
        ),
        DataRow(
          cells: <DataCell>[
            const DataCell(Text('Son 30 Gün', style: TextStyle(fontSize: 13))),
            DataCell(Text(cubit.fetchList30.length.toString(), style: const TextStyle(fontSize: 13))),
            DataCell(
                Text(cubit.calculateMeanValue(cubit.fetchList30).toString(), style: const TextStyle(fontSize: 13))),
          ],
        ),
        DataRow(
          cells: <DataCell>[
            const DataCell(Text('Son 90 Gün', style: TextStyle(fontSize: 13))),
            DataCell(Text(cubit.fetchList90.length.toString(), style: const TextStyle(fontSize: 13))),
            DataCell(
                Text(cubit.calculateMeanValue(cubit.fetchList90).toString(), style: const TextStyle(fontSize: 13))),
          ],
        ),
      ],
    );
  }

  Row _measurementOptions(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      InkWell(
        onTap: () async {
          await context.router.navigate(const ManualMeasurementRoute());
          context.read<MeasurementCubit>().fetchMeasurementData(context);
        },
        child: Container(
          padding: const PagePadding.allLow(),
          width: context.sized.width * 0.43,
          height: 110,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: const GeneralRadius.allNormal(),
              border: Border.all(color: context.general.colorScheme.onSecondary)),
          child: Column(
            children: [
              Image.asset(ImageConstants.instance.manuel, height: 40),
              const SizedBox(height: 10),
              Text(
                'Ölçüm Sonucunu Elle Gir',
                style: context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      InkWell(
        onTap: () async {
          await context.router.navigate(const BluetoothRoute());
          context.read<MeasurementCubit>().fetchMeasurementData(context);
        },
        child: Container(
          padding: const PagePadding.allLow(),
          width: context.sized.width * 0.43,
          height: 110,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: const GeneralRadius.allNormal(),
              border: Border.all(color: context.general.colorScheme.onSecondary)),
          child: Column(
            children: [
              Image.asset(ImageConstants.instance.contour, height: 40),
              const SizedBox(height: 10),
              Text(
                'Bluetooth ile Eşleştir',
                style: context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    ]);
  }
}
