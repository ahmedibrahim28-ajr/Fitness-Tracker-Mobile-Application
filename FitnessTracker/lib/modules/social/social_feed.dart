import 'package:fitness_tracker/layout/bottom_navigation0.1.dart';
import 'package:flutter/material.dart';
import 'package:fitness_tracker/modules/social/widgets/social_header.dart';
import 'package:fitness_tracker/modules/social/widgets/posts_list.dart';
import 'package:fitness_tracker/modules/social/widgets/create_post_button.dart';

class SocialFeed extends StatelessWidget {
  const SocialFeed({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          SocialAppBar(),
          CreatePostButton(),
          PostsList(),
          NavBar(),
        ],
      ),
    );
  }
}
