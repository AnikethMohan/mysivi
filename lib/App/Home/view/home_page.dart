import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_sivi/Common/colors/app_colors.dart';

import 'package:my_sivi/App/Home/controller/home_page_controller.dart';
import 'package:my_sivi/App/Home/view/widgets/add_user_dialog.dart';
import 'package:my_sivi/App/Home/view/widgets/chat_history.dart';
import 'package:my_sivi/App/Home/view/widgets/user_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _sc = Get.put(HomePageController());

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        floatHeaderSlivers: true,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              surfaceTintColor: Colors.transparent,
              shape: Border(
                bottom: BorderSide(color: Colors.grey[300]!, width: 1.0),
              ),
              title: Container(
                height: 45,
                width: 230.w,
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(25.0),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    color: Colors.white,
                  ),
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey[700],
                  tabs: [
                    Tab(text: 'Users'),
                    Tab(text: 'Chat history'),
                  ],
                ),
              ),
              floating: true,
              pinned: false,
              snap: true,
              centerTitle: true,
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: UserList(),
            ),
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: ChatHistory(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: AppColors.appBlue,
        child: Icon(Icons.add_rounded, size: 35, color: Colors.white),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                content: AddUserDialog(
                  onSaved: (name) {
                    if (name.isNotEmpty) {
                      _sc.chatUser.add(name);
                      Navigator.pop(context);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
