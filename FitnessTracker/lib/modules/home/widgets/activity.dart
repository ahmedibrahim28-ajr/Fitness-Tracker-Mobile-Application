import 'package:fitness_tracker/modules/exerciseinfo/exercise_details.dart';
import 'package:flutter/material.dart';

// Exercise data map with images
final Map<String, Map<String, String>> exerciseData = {
  'push ups': {
    'name': 'Push Ups',
    'description': '1. Start in plank position\n2. Lower body\n3. Push back up',
    'videoUrl': 'assets/pics/pushup.mp4',
    'imageUrl': 'assets/pics/pushup.jpg',
  },
  'running': {
    'name': 'Running',
    'description': '1. Maintain posture\n2. Land mid-foot\n3. Swing arms',
    'videoUrl': 'assets/videos/running.mp4',
    'imageUrl': 'assets/pics/running.jpg',
  },
  'squats': {
    'name': 'Squats',
    'description':
        '1. Feet shoulder-width\n2. Lower like sitting\n3. Keep chest up',
    'videoUrl': 'assets/videos/squats.mp4',
    'imageUrl': 'assets/pics/squats.jpg',
  },
  'plank': {
    'name': 'Plank',
    'description': '1. Forearm position\n2. Straight body line\n3. Engage core',
    'videoUrl': 'assets/videos/plank.mp4',
    'imageUrl': 'assets/pics/plank.jpg',
  },
  'cycling': {
    'name': 'Cycling',
    'description': '1. Adjust seat\n2. Steady rhythm\n3. Relax upper body',
    'videoUrl': 'assets/videos/cycling.mp4',
    'imageUrl': 'assets/pics/cycling.jpg',
  },
};

class RecentActivities extends StatelessWidget {
  const RecentActivities({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Today\'s Exercises',
                style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: const [
                  ActivityItem(exercise: 'Push Ups', sets: '10x3'),
                  ActivityItem(exercise: 'Running', duration: '30 min'),
                  ActivityItem(exercise: 'Squats', sets: '15x4'),
                  ActivityItem(exercise: 'Plank', duration: '1 min x3'),
                  ActivityItem(exercise: 'Cycling', duration: '45 min'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ActivityItem extends StatelessWidget {
  final String exercise;
  final String? sets;
  final String? duration;

  const ActivityItem({
    Key? key,
    required this.exercise,
    this.sets,
    this.duration,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final details = exerciseData[exercise.toLowerCase()] ??
        {
          'name': exercise,
          'description': 'Exercise instructions',
          'videoUrl': 'assets/pics/default.mp4',
          'imageUrl': 'assets/pics/default.jpg',
        };

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ExerciseDetailsPage(
            exerciseName: details['name']!,
            exerciseDescription: details['description']!,
            sets: sets,
            duration: duration,
            videoUrl: details['videoUrl']!,
          ),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xffe1e1e1)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFc62721),
              ),
              height: 35,
              width: 35,
              child: CircleAvatar(
                backgroundImage: AssetImage(details['imageUrl']!),
              ),
            ),
            const SizedBox(width: 20),
            Text(exercise,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                )),
            const Expanded(child: SizedBox()),
            if (sets != null) ...[
              const Icon(Icons.fitness_center, size: 12),
              const SizedBox(width: 5),
              Text(sets!,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  )),
            ],
            if (duration != null) ...[
              const SizedBox(width: 10),
              const Icon(Icons.timer, size: 12),
              const SizedBox(width: 5),
              Text(duration!,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  )),
            ],
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }
}
