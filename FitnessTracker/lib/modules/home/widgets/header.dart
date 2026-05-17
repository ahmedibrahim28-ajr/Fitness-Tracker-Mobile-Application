import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({Key? key}) : super(key: key);
  Future<String?> _getUsername() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    final doc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    return doc.data()?['username']; // adjust if you use another field name
  }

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

  void _showMenu(BuildContext context) {
    showMenu(
      context: context,
      position: const RelativeRect.fromLTRB(16, 80, 20, 0),
      items: [
        PopupMenuItem(
          child: const Text('Meal Plan'),
          onTap: () => Navigator.pushNamed(context, '/meal-plan'),
        ),
        PopupMenuItem(
          child: const Text('challanges'),
          onTap: () => Navigator.pushNamed(context, '/challenges'),
        ),
        PopupMenuItem(
          child: const Text('profile edit'),
          onTap: () => Navigator.pushNamed(context, '/profileedit'),
        ),
        PopupMenuItem(
            child: const Text("logout"),
            onTap: () async {
              await FirebaseAuth.instance.signOut();
            }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 200,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFFc62721),
          ),
          Positioned(
            top: 20,
            left: 20,
            child: IconButton(
              onPressed: () => _showMenu(context),
              icon: const Icon(
                Icons.menu,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: 35,
            right: 40,
            child: FutureBuilder<String?>(
              future: _getUsername_letter(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.grey,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  );
                }

                final letter = snapshot.data ?? '?';

                return CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  child: Text(
                    letter,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFc62721),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            left: 33,
            bottom: 20,
            child: FutureBuilder<String?>(
              future: _getUsername(),
              builder: (context, snapshot) {
                final name = snapshot.data ?? 'User';
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Hello',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 26,
                      ),
                    ),
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
