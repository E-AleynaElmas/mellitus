import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import '../../../../core/navigation/router.dart';
import '../../../../product/widget/loading_animation.dart';
import '../../../../product/utils/radius/general_radius.dart';
import '../cubit/diabet_infos_cubit.dart';

@RoutePage()
class DiabetInformationsListView extends StatelessWidget {
  const DiabetInformationsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            elevation: 0,
            title: Text('Burada senin için hazırlanmış bilgiler var!',
                style: context.general.textTheme.titleMedium
                    ?.copyWith(color: Colors.black.withValues(alpha: 0.8), fontWeight: FontWeight.bold))),
        body: BlocProvider(
          create: (context) => DiabetInfosCubit(),
          child: BlocConsumer<DiabetInfosCubit, DiabetInfosState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is DiabetInfosInitial) {
                  return const LoadingAnimation();
                } else if (state is DiabetInfosFetch) {
                  return ListView.builder(
                      shrinkWrap: true,
                      itemCount: context.read<DiabetInfosCubit>().fetchList.length,
                      itemBuilder: ((context, index) {
                        return Card(
                          shape: const RoundedRectangleBorder(
                            borderRadius: GeneralRadius.allLow(),
                          ),
                          elevation: 5,
                          color: index.isEven ? context.general.colorScheme.onSecondary : Colors.white,
                          child: ListTile(
                            onTap: () async {
                              await context.router.push(DiabetInformationsDetailRoute(
                                title: context.read<DiabetInfosCubit>().fetchList[index].title.toString(),
                                details: context.read<DiabetInfosCubit>().fetchList[index].details,
                              ));
                            },
                            title: Text(context.read<DiabetInfosCubit>().fetchList[index].title.toString()),
                            trailing: const Icon(Icons.arrow_forward_ios_outlined),
                          ),
                        );
                      }));
                } else {
                  return const Text('Beklenmeyen bir sorun oluştu');
                }
              }),
        ));
  }
}
