import 'package:fitness_tracker/modules/addpost/create_post.dart';
import 'package:flutter/material.dart';

class CreatePostButton extends StatelessWidget {
  const CreatePostButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CreatePostScreen()),
        );
      },
      backgroundColor: const Color(0xff1ebdf8),
      icon: const Icon(Icons.add, size: 20),
      label: const Text(
        "Add Post",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      elevation: 4,
    );
  }
}
