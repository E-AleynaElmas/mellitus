import '../../feature/main/chat/model/message_model.dart';

class ModelAdapter {
  /*

    "notDeletedUsers": message.notDeletedUsers,
            "viewerUsers": [message.userId],
            "lastMessageContent": message.content,
            "lastSender": message.userId,
            "lastMessageType": message.messageType,
            "lastMessageDate": message.messageDate,
            "lastInteractionTime": message.messageDate

  */
  static Map<String, dynamic> chatUpdate(Message message) {
    return {
      "notDeletedUsers": message.notDeletedUsers,
      "viewerUsers": [message.userId],
      "lastMessageContent": message.content.data,
      "lastSender": message.userId,
      "lastMessageType": message.messageType,
      "lastMessageDate": message.messageDate,
      "lastInteractionTime": message.messageDate
    };
  }
}
