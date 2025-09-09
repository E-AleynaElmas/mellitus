import 'dart:io';
import 'package:file_picker/file_picker.dart' as file;
import 'package:auto_route/auto_route.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import 'package:mellitus/product/service/user_state.dart';
import 'package:mellitus/product/widget/loading_animation.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/image_constants.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../model/message_content_model.dart';
import '../model/message_init_model.dart';
import '../service/chat_service.dart';

import 'message_widget.dart';

@RoutePage()
class ChatPageView extends StatefulWidget {
  final MessageInit messageInit;

  const ChatPageView({super.key, required this.messageInit});
  @override
  _ChatPageViewState createState() => _ChatPageViewState();
}

class _ChatPageViewState extends State<ChatPageView> {
  late ScrollController _scrollController;
  late TextEditingController _messageController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _messageController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatCubit>(
      create: (_context) => ChatCubit(ChatDBService(),
          userId: context.read<UserProvider>().currentUser?.id ?? '', chatId: widget.messageInit.chatId ?? ''),
      child: BlocConsumer<ChatCubit, ChatState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is ChatInitial) {
            return const LoadingAnimation();
          } else {
            return _rootView(context, state);
          }
        },
      ),
    );
  }

  Widget _rootView(BuildContext context, ChatState state) {
    var allMessages = context.read<ChatCubit>().allMessages;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.3), offset: const Offset(0, 0), blurRadius: 10.0)
          ]),
          child: AppBar(
            backgroundColor: context.general.colorScheme.primary,
            foregroundColor: context.general.colorScheme.onSecondary,
            iconTheme: IconThemeData(color: context.general.colorScheme.primary),
            actionsIconTheme: IconThemeData(color: context.general.colorScheme.onSecondary),
            flexibleSpace: Container(color: context.general.colorScheme.onSecondary),
            elevation: 0.0,
            leading: IconButton(
                onPressed: () async {
                  context.route.navigation.pop();
                },
                icon: const Icon(Icons.arrow_back_ios_new)),
            title: Text(
              widget.messageInit.targetUserName ?? '',
              style: context.general.textTheme.titleMedium
                  ?.copyWith(color: context.general.colorScheme.primary, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          state is ChatProcess ? const Center(child: CircularProgressIndicator.adaptive()) : Container(),
          Expanded(
            child: allMessages != null && allMessages.isNotEmpty
                ? ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    itemCount: allMessages.isNotEmpty ? allMessages.length : 0,
                    itemBuilder: (context, index) {
                      bool isShowingDate;
                      bool isShowingAvatar;
                      bool isDifferentUser;

                      if (allMessages[index] == allMessages.last ||
                          allMessages[index].messageDate.toDate().day !=
                              allMessages[index + 1].messageDate.toDate().day) {
                        isShowingDate = true;
                      } else {
                        isShowingDate = false;
                      }

                      if (allMessages[index] == allMessages.last ||
                          allMessages[index].userId != allMessages[index + 1].userId) {
                        isDifferentUser = true;
                      } else {
                        isDifferentUser = false;
                      }

                      if (allMessages[index] == allMessages.first ||
                          allMessages[index].userId != allMessages[index - 1].userId) {
                        isShowingAvatar = true;
                      } else {
                        isShowingAvatar = false;
                      }

                      return MessageWidget(
                          chatContext: context,
                          targetId: widget.messageInit.targetId,
                          userId: widget.messageInit.targetId,
                          message: allMessages[index],
                          showDate: isShowingDate,
                          showAvatar: isShowingAvatar,
                          isDifferentUser: isDifferentUser,
                          avatar: AssetImage(ImageConstants.instance.defaultDoctor),
                          isTargetsMessage: allMessages[index].userId != context.read<UserProvider>().currentUser?.id,
                          onTapProfile: () {},
                          username: widget.messageInit.targetUserName ?? '');
                    },
                  )
                : const SizedBox(),
          ),
          Container(
            color: context.general.colorScheme.onSecondary.withValues(alpha: 0.7),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () async {
                        await _showOptionsMenu(context);
                      },
                      child: Icon(Icons.file_present_rounded, color: context.general.colorScheme.primary)),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(left: 8, top: 8, bottom: 15, right: 16),
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 250, 250, 250),
                      border: Border.fromBorderSide(BorderSide(color: Colors.grey)),
                      borderRadius: BorderRadius.all(Radius.circular(18)),
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(left: 16),
                      child: TextField(
                        controller: _messageController,
                        textCapitalization: TextCapitalization.sentences,
                        keyboardType: TextInputType.multiline,
                        maxLines: 5,
                        minLines: 1,
                        cursorColor: context.general.colorScheme.onSurface,
                        onChanged: (value) {
                          setState(() {});
                        },
                        decoration: const InputDecoration(
                            hintText: 'Mesaj yazın',
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none),
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: context.general.colorScheme.onSurface,
                          fontFamily: "",
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          letterSpacing: -0.33765,
                        ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    _sendMessage(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 100),
                      width: 24,
                      height: 24,
                      child: Icon(
                        Icons.send,
                        size: 24,
                        color: context.general.colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _sendMessage(BuildContext context) {
    context.read<ChatCubit>().writeMessage(
        context: context,
        userId: context.read<UserProvider>().currentUser?.id ?? '',
        content: MessageContent(type: MessageType.text, data: _messageController.text.trim()),
        doctorId: widget.messageInit.targetId,
        doctorName: widget.messageInit.targetUserName ?? '',
        patientName: context.read<UserProvider>().currentUser?.name ?? '',
        patientPhoto: context.read<UserProvider>().currentUser?.photoUrl ?? '');
    _clearTextField();
  }

  void _clearTextField() {
    _messageController.clear();
  }

  _showOptionsMenu(BuildContext contexta) async {
    await showModalBottomSheet(
      context: contexta,
      shape: RoundedRectangleBorder(borderRadius: context.border.lowBorderRadius),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.picture_as_pdf),
              title: const Text('Doküman Yükle'),
              onTap: () async {
                file.FilePickerResult? result = await file.FilePicker.platform
                    .pickFiles(type: file.FileType.custom, allowMultiple: false, allowedExtensions: ['pdf', 'docx']);

                if (result != null) {
                  File file = File(result.files.single.path ?? '');
                  UploadTask _uploadTask = FirebaseStorage.instance
                      .ref()
                      .child("Chats/user_${Provider.of<UserProvider>(contexta, listen: false).currentUser?.id}$file")
                      .putFile(file);
                  TaskSnapshot snapshot = await _uploadTask;
                  String fileUrl = await snapshot.ref.getDownloadURL();
                  await contexta.read<ChatCubit>().writeMessage(
                      context: contexta,
                      userId: contexta.read<UserProvider>().currentUser?.id ?? '',
                      content: MessageContent(type: MessageType.file, data: fileUrl),
                      doctorId: widget.messageInit.targetId,
                      doctorName: widget.messageInit.targetUserName ?? '',
                      patientName: contexta.read<UserProvider>().currentUser?.name ?? '',
                      patientPhoto: contexta.read<UserProvider>().currentUser?.photoUrl ?? '');
                } else {}
                Navigator.pop(context, result);
              },
            ),
            context.sized.emptySizedHeightBoxLow3x
          ],
        );
      },
    );
  }
}
