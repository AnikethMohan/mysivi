import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_sivi/App/Chat/view/chat_page.dart';
import 'package:my_sivi/Common/colors/app_colors.dart';
import 'package:my_sivi/Common/widgets/user_avatar.dart';
import 'package:my_sivi/App/Home/controller/home_page_controller.dart';

class ChatHistory extends StatefulWidget {
  const ChatHistory({super.key});

  @override
  State<ChatHistory> createState() => _ChatHistoryState();
}

class _ChatHistoryState extends State<ChatHistory>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final sc = Get.put(HomePageController());
    return Obx(
      () => ListView.builder(
        padding: EdgeInsets.only(top: 10),
        itemCount: sc.chatUser.length,
        itemBuilder: (context, index) {
          final user = sc.chatUser[index];
          var mintAgo = Random(index).nextInt(10);
          return ListTile(
            onTap: () => Get.to((() => ChatPage(userName: user))),
            leading: UserAvatar(
              avatarInitial: user,
              isActive: false,
              gradient: [
                Color(0xff5ac46f),
                Color(0xff58c17d),
                Color(0xff56bd93),
                Color(0xff55bc9a),
              ],
            ),
            title: Text(user.capitalizeFirst ?? user),
            subtitle: Text(
              'Seen you tommorow ',
              style: TextStyle(fontSize: 12.sp, color: Colors.grey[700]),
            ),
            trailing: Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '$mintAgo min ago',
                  style: TextStyle(color: Colors.grey[700], fontSize: 12),
                ),
                Badge(
                  label: Text('$mintAgo', style: TextStyle(fontSize: 10)),
                  backgroundColor: AppColors.appBlue,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
