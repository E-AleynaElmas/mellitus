import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'message_content_model.dart';

class Message {
  String userId;
  String? chatId;
  MessageContent content;
  int messageType;
  bool isDeleted;
  List<String> notDeletedUsers;
  Timestamp messageDate;
  Timestamp lastInteractionTime;
  String? messageId;
  Message({
    required this.userId,
    required this.chatId,
    required this.content,
    required this.messageType,
    this.isDeleted = false,
    required this.notDeletedUsers,
    required this.messageDate,
    required this.lastInteractionTime,
    this.messageId,
  });

  Message copyWith({
    String? userId,
    String? chatId,
    MessageContent? content,
    int? messageType,
    bool? isDeleted,
    List<String>? notDeletedUsers,
    Timestamp? messageDate,
    Timestamp? lastInteractionTime,
    String? messageId,
  }) {
    return Message(
      userId: userId ?? this.userId,
      chatId: chatId ?? this.chatId,
      content: content ?? this.content,
      messageType: messageType ?? this.messageType,
      isDeleted: isDeleted ?? this.isDeleted,
      notDeletedUsers: notDeletedUsers ?? this.notDeletedUsers,
      messageDate: messageDate ?? this.messageDate,
      lastInteractionTime: lastInteractionTime ?? this.lastInteractionTime,
      messageId: messageId ?? this.messageId,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'chatId': chatId,
      'content': content.data,
      'messageType': messageType,
      'isDeleted': isDeleted,
      'notDeletedUsers': notDeletedUsers,
      'messageDate': messageDate,
      'lastInteractionTime': lastInteractionTime,
    };
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      userId: map['userId'],
      chatId: map['chatId'],
      content: MessageContent(type: MessageType.values[map['messageType']], data: map['content']),
      messageType: map['messageType'],
      isDeleted: map['isDeleted'],
      notDeletedUsers: List<String>.from(map['notDeletedUsers']),
      messageDate: map['messageDate'],
      lastInteractionTime: map['lastInteractionTime'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Message.fromJson(String source) => Message.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Message(userId: $userId, chatId: $chatId, content: $content, messageType: $messageType, isDeleted: $isDeleted, notDeletedUsers: $notDeletedUsers, messageDate: $messageDate, lastInteractionTime: $lastInteractionTime, messageId: $messageId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    final listEquals = const DeepCollectionEquality().equals;

    return other is Message &&
        other.userId == userId &&
        other.chatId == chatId &&
        other.content == content &&
        other.messageType == messageType &&
        other.isDeleted == isDeleted &&
        listEquals(other.notDeletedUsers, notDeletedUsers) &&
        other.messageDate == messageDate &&
        other.lastInteractionTime == lastInteractionTime &&
        other.messageId == messageId;
  }

  @override
  int get hashCode {
    return userId.hashCode ^
        chatId.hashCode ^
        content.hashCode ^
        messageType.hashCode ^
        isDeleted.hashCode ^
        notDeletedUsers.hashCode ^
        messageDate.hashCode ^
        lastInteractionTime.hashCode ^
        messageId.hashCode;
  }
}
