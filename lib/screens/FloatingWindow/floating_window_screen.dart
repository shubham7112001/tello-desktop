import 'dart:developer';

import 'package:devlog/utilities/app_cards/comment_card.dart';
import 'package:devlog/utilities/app_cards/user_detail_card.dart';
import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/material.dart';

class FloatingWindowScreen extends StatefulWidget {
  final int windowID;
  final Map args;
  final WindowController windowController;
  const FloatingWindowScreen(
      {required this.windowID,
      super.key,
      required this.args,
      required this.windowController});

  @override
  State<FloatingWindowScreen> createState() => _FloatingWindowScreenState();
}

class _FloatingWindowScreenState extends State<FloatingWindowScreen> {
  bool useText = false;
  @override
  Widget build(BuildContext context) {
    log("${widget.args}");
    // CardModel cardModel = CardModel.fromJson(widget.args);
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(
            height: 40,
            width: double.infinity,
          ),
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                      CommentCard(comment: "comment", createdAt: DateTime.now()),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  UserCard()
                ],
              )
            ],
          ),
        ],
      )
    );
  }
}