// ignore_for_file: deprecated_member_use

import 'package:auto_route/auto_route.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import 'package:lottie/lottie.dart';
import 'package:mellitus/core/constants/image_constants.dart';
import 'package:mellitus/core/navigation/router.dart';
import 'package:mellitus/product/widget/loading_animation.dart';

import '../cubit/chat_list_cubit.dart';
import '../cubit/chat_list_state.dart';
import '../model/message_init_model.dart';

@RoutePage()
class ChatListPageView extends StatefulWidget {
  const ChatListPageView({super.key});

  @override
  _ChatListPageViewState createState() => _ChatListPageViewState();
}

class _ChatListPageViewState extends State<ChatListPageView> {
  bool clicked = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatListCubit(FirebaseAuth.instance),
      child: BlocBuilder<ChatListCubit, ChatListState>(builder: (context, state) {
        if (state is ChatListInitial) {
          return const LoadingAnimation();
        } else {
          return Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Container(
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.3), offset: const Offset(0, 0), blurRadius: 10.0)
                ]),
                child: AppBar(
                  flexibleSpace: Container(
                    color: context.general.colorScheme.onSecondary,
                  ),
                  elevation: 0.0,
                  title: const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Text("Mesajlarınız", style: TextStyle(fontSize: 17, color: Colors.white)),
                  ),
                ),
              ),
            ),
            body: ListView(
              children: [
                context.read<ChatListCubit>().allChats.isNotEmpty
                    ? buildListViewOldChats(context)
                    : Lottie.asset(ImageConstants.instance.noDoctorLottie),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                  child: Text('Doktorlarımız',
                      style: context.general.textTheme.titleMedium
                          ?.copyWith(color: context.general.colorScheme.onSurface, fontWeight: FontWeight.w700)),
                ),
                buildListViewDoctors(context),
              ],
            ),
          );
        }
      }),
    );
  }

  ListView buildListViewOldChats(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: context.read<ChatListCubit>().allChats.length,
      itemBuilder: (BuildContext context, int index) {
        return InkWell(
          onTap: () {
            context.router.push(ChatPageRoute(
              messageInit: MessageInit(
                targetUserName: context.read<ChatListCubit>().allChats[index].doctorName,
                targetId: context.read<ChatListCubit>().allChats[index].users.first.split('--_--')[1],
                chatId: context.read<ChatListCubit>().allChats[index].chatId,
              ),
            ));
          },
          child: dismissibleDeleteWidget(context, index),
        );
      },
    );
  }

  Container onlyOneMessageCard(BuildContext context, int index) {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 10, bottom: 10),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Row(
              children: <Widget>[
                ClipOval(
                  child: Image.asset(ImageConstants.instance.defaultDoctor, width: 55, height: 55, fit: BoxFit.cover),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    color: Colors.transparent,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(context.read<ChatListCubit>().allChats[index].doctorName,
                            style: context.general.textTheme.titleSmall
                                ?.copyWith(color: context.general.colorScheme.onSurface, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 6),
                        Text(context.read<ChatListCubit>().allChats[index].lastMessageContent ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.general.textTheme.titleSmall
                                ?.copyWith(color: context.general.colorScheme.onSurface)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_sharp, color: context.general.colorScheme.onSurface),
        ],
      ),
    );
  }

  Dismissible dismissibleDeleteWidget(BuildContext context, int index) {
    return Dismissible(
      key: const Key("cbs"),
      background: Container(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(colors: [Color(0xff5eaaa8), Color(0xff056676)]),
          ),
          padding: const EdgeInsets.only(left: 25),
          alignment: Alignment.centerLeft,
          child: const Icon(Icons.restore_from_trash, color: Colors.white)),
      confirmDismiss: (dismissDirection) async {
        return showDialog(
            context: context,
            builder: (_) => CupertinoAlertDialog(
                  title: const Text("Konuşmayı Sil?"),
                  content: const Text(
                      "Silmen halinde konuşma senin gelen kutundan kaldırılır ancak başkalarının gelen kutusundan kaldırılmaz."),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        'Sil',
                        style: TextStyle(color: Colors.red.withValues(alpha: 0.7)),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    TextButton(
                      child: const Text('İptal'),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    )
                  ],
                ));
      },
      child: onlyOneMessageCard(context, index),
    );
  }

  ListView buildListViewDoctors(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: context.read<ChatListCubit>().doctorList.length,
      itemBuilder: (BuildContext context, int index) {
        if (context.read<ChatListCubit>().doctorList.isNotEmpty) {
          return InkWell(
            onTap: () {
              context.router.push(ChatPageRoute(
                messageInit: MessageInit(
                  targetUserName: context.read<ChatListCubit>().doctorList[index].name,
                  targetId: context.read<ChatListCubit>().doctorList[index].id ?? '',
                  chatId: '',
                ),
              ));
            },
            child: Container(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 10, bottom: 10),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Row(
                      children: <Widget>[
                        ClipOval(
                          child: Image.asset(ImageConstants.instance.defaultDoctor,
                              width: 55, height: 55, fit: BoxFit.cover),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Container(
                            color: Colors.transparent,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(context.read<ChatListCubit>().doctorList[index].name ?? '',
                                    style: context.general.textTheme.titleSmall?.copyWith(
                                        color: context.general.colorScheme.onSurface, fontWeight: FontWeight.w700)),
                                const SizedBox(height: 6),
                                Text(context.read<ChatListCubit>().doctorList[index].profession ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.general.textTheme.titleSmall
                                        ?.copyWith(color: context.general.colorScheme.onSurface)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_sharp, color: context.general.colorScheme.onSurface),
                ],
              ),
            ),
          );
        } else {
          return const Text('Şu anda hizmet verecek doktorumuz bulunmamaktadır.');
        }
      },
    );
  }
}
