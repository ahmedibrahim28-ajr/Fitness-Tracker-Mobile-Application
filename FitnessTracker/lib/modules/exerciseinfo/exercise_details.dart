import 'package:flutter/material.dart';

class ExerciseDetailsPage extends StatelessWidget {
  final String exerciseName;
  final String exerciseDescription;
  final String? sets;
  final String? duration;
  final String videoUrl;

  const ExerciseDetailsPage({
    Key? key,
    required this.exerciseName,
    required this.exerciseDescription,
    this.sets,
    this.duration,
    required this.videoUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(exerciseName),
        backgroundColor: const Color(0xff1ebdf8),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video placeholder (replace with actual video player)
            Container(
              height: 250,
              color: Colors.grey[300],
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.play_circle_filled,
                        size: 50, color: Colors.blue),
                    const SizedBox(height: 10),
                    Text('$exerciseName Video',
                        style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),

            // Exercise details section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sets/Duration info
                  if (sets != null || duration != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xffe8f7ff),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          if (sets != null) ...[
                            const Icon(Icons.fitness_center, size: 20),
                            const SizedBox(width: 5),
                            Text('Sets: $sets',
                                style: const TextStyle(fontSize: 16)),
                          ],
                          if (duration != null) ...[
                            const Icon(Icons.timer, size: 20),
                            const SizedBox(width: 5),
                            Text('Duration: $duration',
                                style: const TextStyle(fontSize: 16)),
                          ],
                        ],
                      ),
                    ),
                  const SizedBox(height: 20),

                  // Instructions header
                  Text('Instructions:',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              )),
                  const SizedBox(height: 10),

                  // Exercise description
                  Text(exerciseDescription,
                      style: const TextStyle(fontSize: 16, height: 1.5)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
