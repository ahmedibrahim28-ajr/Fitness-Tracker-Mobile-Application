import 'package:fitness_tracker/layout/bottom_navigation0.1.dart';
import 'package:flutter/material.dart';
import 'package:fitness_tracker/modules/exerciseinfo/exercise_details.dart';

class SearchExercisesPage extends StatefulWidget {
  const SearchExercisesPage({Key? key}) : super(key: key);

  @override
  _SearchExercisesPageState createState() => _SearchExercisesPageState();
}

class _SearchExercisesPageState extends State<SearchExercisesPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> _allExercises = [];
  List<Map<String, String>> _filteredExercises = [];

  @override
  void initState() {
    super.initState();
    // Initialize with all available exercises (replacing videoUrl with imageUrl)
    _allExercises = [
      {
        'name': 'Push Ups',
        'description':
            '1. Start in a plank position with hands shoulder-width apart\n'
                '2. Lower your body until your chest nearly touches the floor\n'
                '3. Push back up to the starting position\n'
                '4. Keep your core engaged throughout the movement',
        'imageUrl': 'assets/pics/pushup.jpg',
      },
      {
        'name': 'Running',
        'description':
            '1. Maintain good posture with head up and back straight\n'
                '2. Land mid-foot, not on your heel or toes\n'
                '3. Keep your arms at 90 degrees and swing naturally\n'
                '4. Breathe rhythmically and stay hydrated',
        'imageUrl': 'assets/pics/running.jpg',
      },
      {
        'name': 'Squats',
        'description': '1. Stand with feet shoulder-width apart\n'
            '2. Lower your body as if sitting in a chair\n'
            '3. Keep your knees behind your toes\n'
            '4. Push through your heels to return to standing',
        'imageUrl': 'assets/pics/squats.jpg',
      },
      {
        'name': 'Plank',
        'description': '1. Start in a push-up position\n'
            '2. Lower onto your forearms\n'
            '3. Keep your body in a straight line\n'
            '4. Engage your core and hold the position',
        'imageUrl': 'assets/pics/plank.jpg',
      },
      {
        'name': 'Cycling',
        'description': '1. Adjust your seat height properly\n'
            '2. Maintain a steady pedaling rhythm\n'
            '3. Keep your upper body relaxed\n'
            '4. Use proper gear shifting techniques',
        'imageUrl': 'assets/pics/cycling.jpg',
      },
    ];
    _filteredExercises = _allExercises;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchExercises(String query) {
    setState(() {
      _filteredExercises = _allExercises
          .where((exercise) =>
              exercise['name']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Exercises'),
        backgroundColor: const Color(0xff1ebdf8),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search exercises...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: _searchExercises,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredExercises.length,
              itemBuilder: (context, index) {
                final exercise = _filteredExercises[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xffcff2ff),
                    backgroundImage: exercise['imageUrl'] != null
                        ? AssetImage(exercise['imageUrl']!)
                        : const AssetImage(
                            'assets/images/default.png'), // Use a default fallback image
                  ),
                  title: Text(exercise['name']!),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ExerciseDetailsPage(
                          exerciseName: exercise['name']!,
                          exerciseDescription: exercise['description']!,
                          videoUrl:
                              '', // You can remove this parameter from ExerciseDetailsPage if unused
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const NavBar(),
        ],
      ),
    );
  }
}
