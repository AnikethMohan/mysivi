import 'dart:convert';
import 'dart:developer';
import 'dart:math' hide log;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_sivi/App/Chat/Model/chat_data_model.dart';
import 'package:http/http.dart' as http;

class ChatController extends GetxController {
  ScrollController scrollController = ScrollController();
  RxList<ChatMessage> chatMessages = <ChatMessage>[
    ChatMessage(
      id: UniqueKey().toString(),
      text: 'Hey! how are you doing ? ',
      type: MessageType.receiver,
      timestamp: DateTime.timestamp(),
      senderName: '',
    ),
    ChatMessage(
      id: UniqueKey().toString(),
      text: 'I am doing great how are you  ',
      type: MessageType.you,
      timestamp: DateTime.timestamp(),
      senderName: null,
    ),
    ChatMessage(
      id: UniqueKey().toString(),
      text: 'Pretty good just wanted to check about the project  ',
      type: MessageType.receiver,
      timestamp: DateTime.timestamp(),
      senderName: null,
    ),
    ChatMessage(
      id: UniqueKey().toString(),
      text: 'Oh yes I am making good progress on it',
      type: MessageType.you,
      timestamp: DateTime.timestamp(),
      senderName: null,
    ),
    ChatMessage(
      id: UniqueKey().toString(),
      text: 'Should be ready by tommorow',
      type: MessageType.you,
      timestamp: DateTime.timestamp(),
      senderName: null,
    ),
  ].obs;

  getReply() async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/comments?limit=10'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final comments = data['comments'] as List;
      if (comments.isNotEmpty) {
        final randomComment = comments[Random().nextInt(comments.length)];
        chatMessages.add(
          ChatMessage(
            id: UniqueKey().toString(),
            text: randomComment['body'],
            type: MessageType.receiver,
            timestamp: DateTime.now(),
            senderName: 'Alice',
          ),
        );
      }
    } else {
      log('Failed to get reply: ${response.statusCode}');
    }
  }

  @override
  void onInit() {
    super.onInit();
    chatMessages.listen((_) {
      Future.delayed(Duration(milliseconds: 100), () {
        scrollController.animateTo(
          0.0,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    });
  }
}
