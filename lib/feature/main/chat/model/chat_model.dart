import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';

class Chat {
  List<String> users;
  List<String> notDeletedUsers;
  List<String> viewerUsers;
  Map<String, Timestamp> deletedTime;
  String lastSender;
  int lastMessageType;
  String? lastMessageContent;
  Timestamp lastMessageDate;
  Timestamp lastInteractionTime;
  String chatId;
  String doctorName;
  String patientName;
  String patientPhoto;
  Chat(
      {required this.users,
      required this.notDeletedUsers,
      required this.viewerUsers,
      required this.deletedTime,
      required this.lastSender,
      required this.lastMessageType,
      required this.lastMessageContent,
      required this.lastMessageDate,
      required this.lastInteractionTime,
      required this.chatId,
      required this.doctorName,
      required this.patientName,
      required this.patientPhoto});

  Chat copyWith({
    List<String>? users,
    List<String>? notDeletedUsers,
    List<String>? viewerUsers,
    Map<String, Timestamp>? deletedTime,
    String? lastSender,
    int? lastMessageType,
    String? lastMessageContent,
    Timestamp? lastMessageDate,
    Timestamp? lastInteractionTime,
    String? chatId,
    String? doctorName,
    String? patientName,
    String? patientPhoto,
  }) {
    return Chat(
        users: users ?? this.users,
        notDeletedUsers: notDeletedUsers ?? this.notDeletedUsers,
        viewerUsers: viewerUsers ?? this.viewerUsers,
        deletedTime: deletedTime ?? this.deletedTime,
        lastSender: lastSender ?? this.lastSender,
        lastMessageType: lastMessageType ?? this.lastMessageType,
        lastMessageContent: lastMessageContent ?? this.lastMessageContent,
        lastMessageDate: lastMessageDate ?? this.lastMessageDate,
        lastInteractionTime: lastInteractionTime ?? this.lastInteractionTime,
        chatId: chatId ?? this.chatId,
        doctorName: doctorName ?? this.doctorName,
        patientName: patientName ?? this.patientName,
        patientPhoto: patientPhoto ?? this.patientPhoto);
  }

  Map<String, dynamic> toMap() {
    return {
      'users': users,
      'notDeletedUsers': notDeletedUsers,
      'viewerUsers': viewerUsers,
      'deletedTime': deletedTime,
      'lastSender': lastSender,
      'lastMessageType': lastMessageType,
      'lastMessageContent': lastMessageContent,
      'lastMessageDate': lastMessageDate,
      'lastInteractionTime': lastInteractionTime,
      'chatId': chatId,
      'doctorName': doctorName,
      'patientName': patientName,
      'patientPhoto': patientPhoto,
    };
  }

  factory Chat.fromMap(Map<String, dynamic> map) {
    return Chat(
        users: List<String>.from(map['users']),
        notDeletedUsers: List<String>.from(map['notDeletedUsers']),
        viewerUsers: List<String>.from(map['viewerUsers']),
        deletedTime: Map<String, Timestamp>.from(map['deletedTime']),
        lastSender: map['lastSender'],
        lastMessageType: map['lastMessageType'],
        lastMessageContent: map['lastMessageContent'],
        lastMessageDate: map['lastMessageDate'],
        lastInteractionTime: map['lastInteractionTime'],
        chatId: map['chatId'],
        doctorName: map['doctorName'],
        patientName: map['patientName'],
        patientPhoto: map['patientPhoto']);
  }

  String toJson() => json.encode(toMap());

  factory Chat.fromJson(String source) => Chat.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Chat(users: $users, notDeletedUsers: $notDeletedUsers, viewerUsers: $viewerUsers, deletedTime: $deletedTime, lastSender: $lastSender, lastMessageType: $lastMessageType, lastMessageContent: $lastMessageContent, lastMessageDate: $lastMessageDate, lastInteractionTime: $lastInteractionTime, chatId: $chatId, doctorName: $doctorName)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    final collectionEquals = const DeepCollectionEquality().equals;

    return other is Chat &&
        collectionEquals(other.users, users) &&
        collectionEquals(other.notDeletedUsers, notDeletedUsers) &&
        collectionEquals(other.viewerUsers, viewerUsers) &&
        collectionEquals(other.deletedTime, deletedTime) &&
        other.lastSender == lastSender &&
        other.lastMessageType == lastMessageType &&
        other.lastMessageContent == lastMessageContent &&
        other.lastMessageDate == lastMessageDate &&
        other.lastInteractionTime == lastInteractionTime &&
        other.chatId == chatId;
  }

  @override
  int get hashCode {
    return users.hashCode ^
        notDeletedUsers.hashCode ^
        viewerUsers.hashCode ^
        deletedTime.hashCode ^
        lastSender.hashCode ^
        lastMessageType.hashCode ^
        lastMessageContent.hashCode ^
        lastMessageDate.hashCode ^
        lastInteractionTime.hashCode ^
        chatId.hashCode ^
        doctorName.hashCode ^
        patientName.hashCode ^
        patientPhoto.hashCode;
  }
}
