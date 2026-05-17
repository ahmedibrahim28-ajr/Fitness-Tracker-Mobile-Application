import 'package:fitness_tracker/modules/Challenges/challenges.dart';
import 'package:fitness_tracker/modules/auth/login/login_page.dart';
import 'package:fitness_tracker/modules/auth/register/register_page.dart';
import 'package:fitness_tracker/modules/details/details.dart';
import 'package:fitness_tracker/modules/home/home.dart';
import 'package:fitness_tracker/modules/meal_plan/meal_plan.dart';
import 'package:fitness_tracker/modules/profile-edit/widgets/profilepageinfo.dart';
import 'package:fitness_tracker/modules/search_bar/search.dart';
import 'package:fitness_tracker/modules/social/social_feed.dart';
import 'package:fitness_tracker/modules/porfile_info/profileinfo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  runApp(const RootApp());
}


class RootApp extends StatelessWidget {
  const RootApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        return MaterialApp(
          title: 'Fitness Tracker',
          theme: ThemeData(
            fontFamily: 'Roboto',
            textTheme: const TextTheme(
              displayLarge: TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          debugShowCheckedModeBanner: false,
          home: _getHome(snapshot),
          routes: {
            '/details': (context) => const DetailsPage(),
            '/social': (context) => const SocialFeed(),
            '/profile': (context) => const ProfilePage(),
            '/search-bar': (context) => const SearchExercisesPage(),
            '/meal-plan': (context) => const MealPlanPage(),
            '/challenges': (context) => const ChallengesPage(),
            '/register': (context) => const RegisterPage(),
            '/profileedit': (context) => const ProfileEditPage(),
          },
        );
      },
    );
  }

  Widget _getHome(AsyncSnapshot<User?> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    } else if (snapshot.hasData) {
      return const HomePage();
    } else {
      return const LoginPage();
    }
  }
}
