import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'post_item.dart';

Future<String?> _getUsername_letter() async {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return null;

  final doc =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();
  final username = doc.data()?['username'];

  if (username != null && username is String && username.isNotEmpty) {
    return username[0].toUpperCase();
  }
  return null;
}

class PostsList extends StatelessWidget {
  const PostsList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('posts')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No posts yet'));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              final post = snapshot.data!.docs[index];
              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('users')
                    .doc(post['userId'])
                    .get(),
                builder: (context, userSnapshot) {
                  if (!userSnapshot.hasData) {
                    return const ListTile(title: Text('User not found'));
                  }

                  final user = userSnapshot.data!;
                  return StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('likes')
                        .where('postId', isEqualTo: post.id)
                        .snapshots(),
                    builder: (context, likeSnapshot) {
                      if (!likeSnapshot.hasData) {
                        return const CircularProgressIndicator();
                      }

                      final likes = likeSnapshot.data!.docs.length;
                      final currentUser = FirebaseAuth.instance.currentUser;
                      bool isLiked = likeSnapshot.data!.docs
                          .any((doc) => doc['userId'] == currentUser?.uid);

                      return PostItem(
                        postId: post.id,
                        username: user['username'] ?? 'Unknown',
                        title: post['title'],
                        likes: likes,
                        isLiked: isLiked,
                        onLike: () async {
                          if (currentUser == null) return;

                          if (isLiked) {
                            final likeDoc = likeSnapshot.data!.docs.firstWhere(
                              (doc) => doc['userId'] == currentUser.uid,
                            );
                            await FirebaseFirestore.instance
                                .collection('likes')
                                .doc(likeDoc.id)
                                .delete();
                          } else {
                            await FirebaseFirestore.instance
                                .collection('likes')
                                .add({
                              'postId': post.id,
                              'userId': currentUser.uid,
                              'timestamp': FieldValue.serverTimestamp(),
                            });
                          }
                        },
                        onComment: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) =>
                                CommentBottomSheet(postId: post.id),
                          );
                        },
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class CommentBottomSheet extends StatefulWidget {
  final String postId;

  const CommentBottomSheet({Key? key, required this.postId}) : super(key: key);

  @override
  _CommentBottomSheetState createState() => _CommentBottomSheetState();
}

class _CommentBottomSheetState extends State<CommentBottomSheet> {
  final TextEditingController _commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 16),
          const Text(
            'Comments',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          Expanded(
              child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('comments')
                .where('postId', isEqualTo: widget.postId)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(child: Text('No comments yet'));
              }

              return ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  final comment = snapshot.data!.docs[index];
                  return FutureBuilder<DocumentSnapshot>(
                    future: FirebaseFirestore.instance
                        .collection('users')
                        .doc(comment['userId'])
                        .get(),
                    builder: (context, userSnapshot) {
                      if (userSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const ListTile(
                          title: Text('Loading...'),
                        );
                      }

                      final user = userSnapshot.data!;
                      return ListTile(
                        leading: FutureBuilder<String?>(
                          future: _getUsername_letter(),
                          builder: (context, snapshot) {
                            final letter = snapshot.data ?? '?';
                            return CircleAvatar(
                              radius: 40,
                              child: Text(
                                letter,
                                style: const TextStyle(
                                    fontSize: 40, fontWeight: FontWeight.bold),
                              ),
                            );
                          },
                        ),
                        title: Text(user['username']),
                        subtitle: Text(comment['text']),
                      );
                    },
                  );
                },
              );
            },
          )),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: const InputDecoration(
                      hintText: 'Write a comment...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () async {
                    if (_commentController.text.trim().isEmpty) return;

                    final currentUser = FirebaseAuth.instance.currentUser;
                    if (currentUser == null) return;

                    await FirebaseFirestore.instance
                        .collection('comments')
                        .add({
                      'postId': widget.postId,
                      'userId': currentUser.uid,
                      'text': _commentController.text.trim(),
                      'timestamp': FieldValue.serverTimestamp(),
                    });

                    _commentController.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }
}
