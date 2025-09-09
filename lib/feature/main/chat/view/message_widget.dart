import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:kartal/kartal.dart';
import 'package:url_launcher/url_launcher.dart';
import '../model/message_model.dart';

class MessageWidget extends StatefulWidget {
  final BuildContext chatContext;
  final String targetId;
  final Message message;
  final String userId;
  final String username;
  final ImageProvider avatar;
  final bool isTargetsMessage;
  final bool showDate;
  final bool showAvatar;
  final bool isDifferentUser;
  final Function() onTapProfile;

  const MessageWidget(
      {super.key,
      required this.chatContext,
      required this.targetId,
      required this.message,
      required this.userId,
      required this.username,
      required this.avatar,
      required this.isTargetsMessage,
      required this.showDate,
      required this.showAvatar,
      required this.isDifferentUser,
      required this.onTapProfile});

  @override
  _MessageWidgetState createState() => _MessageWidgetState();
}

class _MessageWidgetState extends State<MessageWidget> {
  @override
  Widget build(BuildContext context) {
    if (widget.isTargetsMessage) {
      return _toUserMessage();
    } else {
      return _myMessage();
    }
  }

  Widget _toUserMessage() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
        child: Column(
          children: [
            widget.showDate
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Stack(
                      children: [
                        const Divider(thickness: 2),
                        Center(
                          child: Container(
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text(
                                timeago.format(widget.message.messageDate.toDate(), locale: 'tr'),
                                style: TextStyle(color: Colors.grey[600], fontSize: 12),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                : Container(),
            SizedBox(height: widget.isDifferentUser ? 20 : 0),
            SizedBox(
              width: double.infinity,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 2.0, right: 8.0),
                      child: widget.showAvatar
                          ? Align(
                              alignment: Alignment.bottomLeft,
                              child: CircleAvatar(backgroundImage: widget.avatar),
                            )
                          : const SizedBox(height: 40, width: 40),
                    ),
                    Flexible(
                      child: Container(
                          padding: const EdgeInsets.all(5),
                          margin: const EdgeInsets.symmetric(vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                                topRight: Radius.circular(15)),
                            boxShadow: [
                              BoxShadow(
                                  color: const Color(0xFF68DCDE).withValues(alpha: 0.3),
                                  spreadRadius: 1,
                                  blurRadius: 2),
                            ],
                          ),
                          child: _getMessageContent),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      child: Text(
                        timeago.format(widget.message.messageDate.toDate(), locale: 'tr'),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 10),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      );

  Widget get _getMessageContent {
    if (widget.message.messageType == 0) {
      return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Text(widget.message.content.data!,
              textAlign: TextAlign.left,
              style: context.general.textTheme.titleSmall
                  ?.copyWith(color: Colors.black.withValues(alpha: 0.85), fontSize: 13)));
    } else if (widget.message.messageType == 2) {
      return InkWell(
        onTap: () async {
          launch(widget.message.content.data!);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Text(widget.message.content.data!.toString().split('Inbox%')[1].split('?alt')[0],
              textAlign: TextAlign.left,
              style: context.general.textTheme.titleSmall
                  ?.copyWith(color: const Color(0xFF146C85), decoration: TextDecoration.underline, fontSize: 13)),
        ),
      );
    }
    return const SizedBox();
  }

  Widget _myMessage() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
        child: Column(
          children: [
            widget.showDate
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Stack(
                      children: [
                        const Divider(thickness: 2),
                        Center(
                          child: Container(
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text(
                                timeago.format(widget.message.messageDate.toDate(), locale: 'tr'),
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                : Container(),
            SizedBox(height: widget.isDifferentUser ? 20 : 0),
            SizedBox(
              width: double.infinity,
              child: Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 2.0, left: 8.0),
                      child: Text(
                        timeago.format(widget.message.messageDate.toDate(), locale: 'tr'),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 10),
                      ),
                    ),
                    Flexible(
                      child: Container(
                          padding: const EdgeInsets.all(5),
                          margin: const EdgeInsets.symmetric(vertical: 3),
                          decoration: BoxDecoration(
                            color: context.general.colorScheme.onSecondary.withValues(alpha: 0.4),
                            borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                                topLeft: Radius.circular(15)),
                            boxShadow: [
                              BoxShadow(
                                  color: const Color(0xFF68DCDE).withValues(alpha: 0.3),
                                  spreadRadius: 1,
                                  blurRadius: 2),
                            ],
                          ),
                          child: _getMessageContent),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}
