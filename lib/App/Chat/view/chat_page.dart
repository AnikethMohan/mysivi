import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:my_sivi/App/Chat/Model/chat_data_model.dart';
import 'package:my_sivi/App/Chat/controller/chat_controller.dart';
import 'package:my_sivi/Common/colors/app_colors.dart';
import 'package:my_sivi/Common/widgets/user_avatar.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _sc = Get.put(ChatController());
  TextEditingController myController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Row(
          spacing: 10,
          children: [
            UserAvatar(avatarInitial: 'A'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Alice Jhonson', style: TextStyle(fontSize: 12.sp)),
                Text(
                  'Online',
                  style: TextStyle(fontSize: 10.sp, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (_sc.chatMessages.isNotEmpty) {
          return ListView.separated(
            controller: _sc.scrollController,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
            reverse: true,
            itemCount: _sc.chatMessages.length,
            itemBuilder: (context, index) {
              var message =
                  _sc.chatMessages[_sc.chatMessages.length - 1 - index];
              if (message.type == MessageType.you) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5.w,
                  children: [
                    MessageTimeCol(message: message),
                    UserAvatar(
                      avatarInitial: 'Y',
                      gradient: AppColors.youGradient,
                      diameter: 30,
                    ),
                  ],
                );
              }
              return Row(
                spacing: 5.w,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UserAvatar(avatarInitial: 'A'),
                  MessageTimeCol(message: message),
                ],
              );
            },
            separatorBuilder: (context, index) => SizedBox(height: 15.h),
          );
        }
        return Center(child: Text('Start a chat with'));
      }),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 20.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.only(left: 16.w),
                padding: EdgeInsets.only(left: 20),
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: TextField(
                  controller: myController,
                  decoration: InputDecoration(border: InputBorder.none),
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                if (myController.text.isNotEmpty) {
                  _sc.chatMessages.add(
                    ChatMessage(
                      id: UniqueKey().toString(),
                      text: myController.text,
                      type: MessageType.you,
                      timestamp: DateTime.now(),
                      senderName: 'You',
                    ),
                  );
                  myController.clear();
                  _sc.getReply();
                }
              },
              icon: Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}

class MessageTimeCol extends StatelessWidget {
  const MessageTimeCol({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final isYou = message.type == MessageType.you;
    return Column(
      spacing: 3.h,
      crossAxisAlignment: isYou
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(maxWidth: Get.width * 0.6),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isYou ? AppColors.appBlue : AppColors.lightGrey,
            borderRadius: BorderRadius.only(
              topLeft: isYou ? Radius.circular(15) : Radius.circular(4),
              bottomLeft: Radius.circular(15),
              bottomRight: Radius.circular(15),
              topRight: isYou ? Radius.circular(4) : Radius.circular(15),
            ),
          ),
          child: Text(
            message.text ?? '',
            style: TextStyle(color: isYou ? Colors.white : Colors.black),
          ),
        ),
        Text(
          DateFormat('hh:MM a').format(message.timestamp ?? DateTime.now()),
          style: TextStyle(fontSize: 10.sp, color: AppColors.subtitleColor),
        ),
      ],
    );
  }
}
