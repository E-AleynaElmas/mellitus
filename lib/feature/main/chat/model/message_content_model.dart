import 'dart:convert';
import 'dart:io';

enum MessageType { text, image, file }

class MessageContent {
  MessageType type;
  File? file;
  String? data;
  MessageContent({
    required this.type,
    this.file,
    this.data,
  });

  MessageContent copyWith({
    MessageType? type,
    File? file,
    String? data,
  }) {
    return MessageContent(type: type ?? this.type, file: file ?? this.file, data: data ?? this.data);
  }

  Map<String, dynamic> toMap() {
    return {'type': type, 'file': file, 'data': data};
  }

  factory MessageContent.fromMap(Map<String, dynamic> map) {
    return MessageContent(type: map['type'], file: map['file'], data: map['data']);
  }

  String toJson() => json.encode(toMap());

  factory MessageContent.fromJson(String source) => MessageContent.fromMap(json.decode(source));

  @override
  String toString() => 'MessageContent(type: $type, file: $file, data: $data)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is MessageContent && other.type == type && other.file == file && other.data == data;
  }

  @override
  int get hashCode => type.hashCode ^ file.hashCode ^ data.hashCode;
}
