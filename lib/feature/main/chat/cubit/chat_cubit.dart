import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/chat_model.dart';
import '../model/message_content_model.dart';
import '../model/message_model.dart';
import '../service/chat_service.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(this.chatDBService, {required String userId, required this.chatId}) : super(ChatInitial()) {
    chatDBService.getAllDoctors();
    getChat(chatId: chatId, myUserId: userId);
    //getMessages(userId: userId, chatId: chatId);
  }

  final IChatDBService chatDBService;
  List<Message>? allMessages;
  StreamSubscription? _messageSubscription;
  bool hasMore = true;
  String chatId;
  Chat? currentChat;
  File? file;

  Future<void> writeMessage(
      {required BuildContext context,
      required String userId,
      required MessageContent content,
      required String doctorId,
      required String doctorName,
      required String patientName,
      required String patientPhoto}) async {
    var message = Message(
        userId: userId,
        chatId: chatId,
        content: content,
        messageType: content.type.index,
        messageDate: Timestamp.now(),
        lastInteractionTime: Timestamp.now(),
        notDeletedUsers: [userId, doctorId],
        isDeleted: false);
    if (allMessages != null) {
      allMessages!.insert(0, message);
    } else {
      allMessages = [];
      allMessages!.insert(0, message);
    }
    await chatDBService.writeMessage(
        userId: userId,
        chatId: chatId,
        messageContent: content,
        doctorId: doctorId,
        doctorName: doctorName,
        patientName: patientName,
        patientPhoto: patientPhoto);
    print(content.file);

    emit(ChatWriting());
  }

  getChat({required String myUserId, required String chatId}) async {
    emit(ChatProcess());
    var response = await chatDBService.getChat(chatId: chatId);

    if (response.content != null) {
      chatId = (response.content as Chat).chatId;
      currentChat = (response.content as Chat);
      getMessages(userId: myUserId, chatId: chatId);
    } else {
      emit(ChatIdle());
    }
  }

  Future<void> getMessages(
      {required String userId, required String chatId, Message? lastMessage, Timestamp? deletedTime}) async {
    emit(ChatProcess());
    var response = await chatDBService.getMessages(userId: userId, chatId: chatId, deletedTime: deletedTime);
    if (lastMessage == null) {
      allMessages = response;
    } else {
      allMessages?.insertAll(0, response);
    }

    if (response.isNotEmpty && lastMessage == null) {
      _listenMessages(userId: userId, chatId: chatId);
    } else {
      emit(ChatIdle());
    }
  }

  _listenMessages({required String userId, required String chatId}) {
    emit(ChatListening());
    _messageSubscription = chatDBService.listenMessages(userId: userId, chatId: chatId).listen((event) {
      if (event.isNotEmpty && event.first.userId != userId) {
        emit(ChatAdding());
        allMessages!.insertAll(0, event);
      }
      emit(ChatListening());
    });
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }
}
