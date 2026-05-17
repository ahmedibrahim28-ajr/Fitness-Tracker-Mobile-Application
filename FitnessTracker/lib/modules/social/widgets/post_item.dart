import 'package:flutter/material.dart';

class PostItem extends StatelessWidget {
  final String postId;
  final String username;
  final String title;
  final int likes;
  final bool isLiked;
  final VoidCallback onLike;
  final VoidCallback onComment;

  const PostItem({
    Key? key,
    required this.postId,
    required this.username,
    required this.title,
    this.likes = 0,
    this.isLiked = false,
    required this.onLike,
    required this.onComment,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage('assets/test.jpg'),
            ),
            title: Text(username),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.favorite,
                    color: isLiked ? Colors.red : Colors.grey,
                  ),
                  onPressed: onLike,
                ),
                Text('$likes'),
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.comment, color: Colors.grey),
                  onPressed: onComment,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
