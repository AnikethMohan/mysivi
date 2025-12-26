import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_sivi/App/Chat/view/chat_page.dart';
import 'package:my_sivi/Common/widgets/user_avatar.dart';
import 'package:my_sivi/App/Home/controller/home_page_controller.dart';

class UserList extends StatefulWidget {
  const UserList({super.key});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList>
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
          bool isActive = Random(index).nextBool();
          return InkWell(
            onTap: () => Get.to((() => ChatPage())),
            child: ListTile(
              leading: UserAvatar(
                avatarInitial: user[0].toUpperCase(),
                isActive: isActive,
              ),
              title: Text(user.capitalizeFirst ?? user),
              subtitle: Text(
                isActive ? 'Online' : 'Seen few minutes ago',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey[700]),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
