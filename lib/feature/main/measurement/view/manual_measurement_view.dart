import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import '../../../../core/constants/image_constants.dart';
import '../../../../product/utils/padding/page_padding.dart';
import '../../../../product/utils/radius/general_radius.dart';
import '../../../../product/widget/text_form_fields.dart';

import '../../../../product/widget/elevated_circular_button.dart';
import '../../../../product/widget/select_datetime.dart';
import '../cubit/measurement_cubit.dart';
import '../model/measurement_model.dart';
import '../service/measurement_service.dart';

@RoutePage()
class ManualMeasurementView extends StatelessWidget {
  const ManualMeasurementView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MeasurementCubit(),
      child: BlocBuilder<MeasurementCubit, MeasurementState>(builder: (context, state) {
        return Scaffold(
            backgroundColor: context.general.colorScheme.onSecondary,
            body: SingleChildScrollView(
              child: Container(
                height: context.sized.height,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: ExactAssetImage(ImageConstants.instance.blurredBackground),
                    fit: BoxFit.cover,
                  ),
                ),
                child: ClipRRect(
                  // make sure we apply clip it properly
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        context.sized.emptySizedHeightBoxNormal,
                        Align(
                            alignment: Alignment.centerLeft,
                            child: IconButton(
                                onPressed: () {
                                  context.route.navigation.pop();
                                },
                                icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF022C3C)))),
                        context.sized.emptySizedHeightBoxHigh,
                        context.sized.emptySizedHeightBoxLow3x,
                        Container(
                          padding: const PagePadding.all(),
                          margin: const PagePadding.all(),
                          decoration: const BoxDecoration(borderRadius: GeneralRadius.allLow(), color: Colors.white),
                          child: Form(
                            key: context.read<MeasurementCubit>().measurementFormKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                context.sized.emptySizedHeightBoxLow,
                                Text('Şekerinizi ölçtüğünüz tarih ve saat?',
                                    style:
                                        context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                                context.sized.emptySizedHeightBoxLow,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        context.read<MeasurementCubit>().selectDate(context);
                                      },
                                      child: SizedBox(
                                        width: context.sized.width * .4,
                                        child: InkWell(
                                          onTap: () {
                                            context.read<MeasurementCubit>().selectDate(context);
                                          },
                                          child: defaultDateTime(context,
                                              controller: context.read<MeasurementCubit>().dateController,
                                              icon: Icons.date_range),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: context.sized.width * .35,
                                      child: InkWell(
                                        onTap: () {
                                          context.read<MeasurementCubit>().selectTime(context);
                                        },
                                        child: defaultDateTime(context,
                                            controller: context.read<MeasurementCubit>().timeController,
                                            icon: Icons.timer),
                                      ),
                                    ),
                                  ],
                                ),
                                context.sized.emptySizedHeightBoxLow,
                                context.sized.emptySizedHeightBoxLow,
                                Text('Ölçüm Sonucunuz',
                                    style:
                                        context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                                context.sized.emptySizedHeightBoxLow,
                                context.sized.emptySizedHeightBoxLow,
                                defaultTextField(context,
                                    controller: context.read<MeasurementCubit>().measurementValueController,
                                    icon: Icons.health_and_safety,
                                    text: 'Şeker Sonucu',
                                    type: TextInputType.number),
                                context.sized.emptySizedHeightBoxLow3x,
                                Align(
                                  alignment: Alignment.center,
                                  child: CustomElevatedButton(
                                      title: 'Kaydet',
                                      buttonWidth: context.sized.width,
                                      icon: Icons.save,
                                      onPressed: () async {
                                        if (context
                                            .read<MeasurementCubit>()
                                            .measurementFormKey
                                            .currentState!
                                            .validate()) {
                                          await MeasurementService().setManualMeasurementValue(
                                              measurementModel: MeasurementModel(
                                                  int.parse(
                                                      context.read<MeasurementCubit>().measurementValueController.text),
                                                  DateTime.parse(context.read<MeasurementCubit>().dateController.text +
                                                      ' ' +
                                                      context.read<MeasurementCubit>().timeController.text)),
                                              context: context);
                                          context.read<MeasurementCubit>().measurementValueController.clear();

                                           context.route.navigation.pop();
                                        }
                                      },
                                      isWhite: false),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
      }),
    );
  }
}
