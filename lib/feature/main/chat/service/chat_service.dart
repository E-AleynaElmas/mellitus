import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/database_fields.dart';
import '../../../../core/constants/error_firebase_codes.dart';
import '../../../../product/utils/model_adapter.dart';
import '../model/chat_model.dart';
import '../model/doctor_model.dart';
import '../model/message_content_model.dart';
import '../model/message_model.dart';
import '../model/simple_result.dart';

abstract class IChatDBService {
  Future writeMessage(
      {required String userId,
      String? chatId,
      required MessageContent messageContent,
      required String doctorId,
      required String doctorName,
      required String patientName,
      required String patientPhoto});
  Future<SimpleResult> getChat({required String chatId});
  Future getAllDoctors();
  Stream<List<Chat>> listenChats({required String userId});
  Stream<List<Message>> listenMessages({required String userId, required String chatId});
  Future<List<Message>> getMessages(
      {required String userId, required String chatId, Message? lastMessage, Timestamp? deletedTime});
  Future viewChat({required String userId, required String chatId});
  Future<List<Chat>> getChats({required String userId});
}

class ChatDBService extends IChatDBService {
  final FirebaseFirestore _mDatabase = FirebaseFirestore.instance;
  @override
  Future writeMessage(
      {required String userId,
      String? chatId,
      required MessageContent messageContent,
      required String doctorId,
      required String doctorName,
      required String patientName,
      required String patientPhoto}) async {
    try {
      DocumentReference chatRef;
      String? currentChatId = chatId;
      bool isNewChat = currentChatId == '' ? true : false;

      var message = Message(
          userId: userId,
          chatId: chatId,
          content: messageContent,
          messageType: messageContent.type.index,
          messageDate: Timestamp.now(),
          lastInteractionTime: Timestamp.now(),
          notDeletedUsers: [userId, doctorId],
          isDeleted: false);

      if (currentChatId == '') {
        chatRef = _mDatabase.collection('Chats').doc();
        currentChatId = chatRef.id;
      } else {
        chatRef = _mDatabase.collection('Chats').doc(currentChatId);
      }

      DocumentReference _messageRef = _mDatabase.collection('Chats').doc(chatRef.id).collection('Messages').doc();

      Chat newChat = Chat(
          chatId: chatRef.id,
          users: [
            "${message.notDeletedUsers[0]}--_--${message.notDeletedUsers[1]}",
            "${message.notDeletedUsers[1]}--_--${message.notDeletedUsers[0]}"
          ],
          notDeletedUsers: message.notDeletedUsers,
          viewerUsers: [message.userId],
          doctorName: doctorName,
          patientName: patientName,
          patientPhoto: patientPhoto,
          deletedTime: {},
          lastMessageContent: message.content.data ?? 'null',
          lastSender: message.userId,
          lastMessageType: message.messageType,
          lastMessageDate: message.messageDate,
          lastInteractionTime: message.messageDate);

      message.chatId = chatRef.id;

      await _mDatabase.runTransaction((Transaction transaction) async {
        transaction.set(_messageRef, message.toMap());
        if (isNewChat) {
          transaction.set(chatRef, newChat.toMap());
        } else {
          transaction.update(chatRef, ModelAdapter.chatUpdate(message));
        }
      });
      newChat.chatId = chatRef.id;
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Future<SimpleResult> getChat({required String chatId}) async {
    try {
      if (chatId != '') {
        var response = await _mDatabase.collection('Chats').doc(chatId).get();
        if (response.exists) {
          Chat newChat = Chat.fromMap((response.data() as Map<String, dynamic>));
          newChat.chatId = response.id;
          return SimpleResult(isSuccess: true, content: newChat);
        } else {
          return SimpleResult(isSuccess: true, content: null);
        }
      } else {
        return SimpleResult(isSuccess: true, content: null);
      }
    } catch (e) {
      return SimpleResult(isSuccess: false, errorCode: ErrorFirebaseCodes.fetchChatError, errorMessage: e.toString());
    }
  }

  @override
  Stream<List<Chat>> listenChats({required String userId}) {
    return _mDatabase
        .collection('Chats')
        .where(ChatFilters.notDeletedUsers.rawValue, arrayContains: userId)
        .orderBy(ChatFilters.lastInteractionTime.rawValue, descending: false)
        .startAfter([Timestamp.now()])
        .snapshots()
        .map((event) => event.docChanges.map((e) {
              var chat = Chat.fromMap((e.doc.data() as Map<String, dynamic>));
              chat.chatId = e.doc.id;
              return chat;
            }).toList());
  }

  @override
  Stream<List<Message>> listenMessages({required String userId, required String chatId}) {
    return _mDatabase
        .collection('Chats')
        .doc(chatId)
        .collection('Messages')
        .where(MessageFilters.notDeletedUsers.rawValue, arrayContains: userId)
        .where(MessageFilters.isDeleted.rawValue, isEqualTo: false)
        .orderBy(MessageFilters.lastInteractionTime.rawValue, descending: false)
        .startAfter([Timestamp.now()])
        .snapshots()
        .map((event) => event.docChanges.map((e) {
              var message = Message.fromMap((e.doc.data() as Map<String, dynamic>));
              message.messageId = e.doc.id;
              return message;
            }).toList());
  }

  @override
  Future<List<Message>> getMessages(
      {required String userId, required String chatId, Message? lastMessage, Timestamp? deletedTime}) async {
    QuerySnapshot snapshot;
    List<Message> allMessages = [];

    if (lastMessage == null) {
      snapshot = await _mDatabase
          .collection('Chats')
          .doc(chatId)
          .collection('Messages')
          .orderBy(MessageFilters.messageDate.rawValue, descending: true)
          .endBefore([deletedTime])
          .limit(20)
          .get();
    } else {
      snapshot = await _mDatabase
          .collection('Chats')
          .doc(chatId)
          .collection('Messages')
          .orderBy(MessageFilters.messageDate.rawValue, descending: true)
          .startAfter([lastMessage.messageDate])
          .endBefore([deletedTime])
          .limit(20)
          .get();
    }

    for (DocumentSnapshot snap in snapshot.docs) {
      Message newMessage = Message.fromMap((snap.data() as Map<String, dynamic>));
      newMessage.messageId = snap.id;
      allMessages.add(newMessage);
    }

    return allMessages;
  }

  @override
  Future viewChat({required String userId, required String chatId}) async {
    try {
      _mDatabase.runTransaction((Transaction transaction) async {
        transaction.update(_mDatabase.collection('Chats').doc(chatId), {
          ChatFilters.viewerUsers.rawValue: FieldValue.arrayRemove([userId]),
          ChatFilters.lastInteractionTime.rawValue: FieldValue.serverTimestamp(),
        });
        transaction.update(_mDatabase.collection('Chats').doc(chatId), {
          ChatFilters.viewerUsers.rawValue: FieldValue.arrayUnion([userId])
        });
      });

      // return SimpleResult(isSuccess: true);
    } catch (e) {
      // return SimpleResult(isSuccess: false, errorCode: ErrorFirebaseCodes.viewMessageError, errorMessage: e.toString());
    }
  }

  @override
  Future<List<Chat>> getChats({required String userId}) async {
    QuerySnapshot snapshot;
    List<Chat> allChats = [];

    snapshot = await _mDatabase
        .collection('Chats')
        .where(ChatFilters.notDeletedUsers.rawValue, arrayContains: userId)
        .orderBy(ChatFilters.lastMessageDate.rawValue, descending: true)
        .get();

    for (DocumentSnapshot snap in snapshot.docs) {
      Chat newChat = Chat.fromMap((snap.data() as Map<String, dynamic>));
      newChat.chatId = snap.id;
      allChats.add(newChat);
    }
    return allChats;
  }

  @override
  Future<List<DoctorModel>> getAllDoctors() async {
    try {
      var data = await FirebaseFirestore.instance.collection('Users').where('isDoctor', isEqualTo: true).get();
      final items = data.docs.map((e) {
        final item = DoctorModel().fromJson(e.data());
        return item;
      }).toList();
      return items;
    } catch (e) {
      throw UnimplementedError();
    }
  }
}
