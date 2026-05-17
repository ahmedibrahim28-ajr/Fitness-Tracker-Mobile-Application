import 'package:flutter/material.dart';

class ChallengesPage extends StatefulWidget {
  const ChallengesPage({Key? key}) : super(key: key);

  @override
  _ChallengesPageState createState() => _ChallengesPageState();
}

class _ChallengesPageState extends State<ChallengesPage> {

  final Map<String, bool> _challengeStatus = {
    'Monday': false,
    'Tuesday': false,
    'Wednesday': false,
    'Thursday': false,
    'Friday': false,
    'Saturday': false,
    'Sunday': true, 
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Challenges'),
        backgroundColor: const Color(0xff1ebdf8),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildChallengeCard(
            context,
            day: 'Monday',
            challenge: '50 Push Ups',
            isRestDay: false,
          ),
          _buildChallengeCard(
            context,
            day: 'Tuesday',
            challenge: '5 Minute Plank',
            isRestDay: false,
          ),
          _buildChallengeCard(
            context,
            day: 'Wednesday',
            challenge: '100 Squats',
            isRestDay: false,
          ),
          _buildChallengeCard(
            context,
            day: 'Thursday',
            challenge: '30 Pull Ups',
            isRestDay: false,
          ),
          _buildChallengeCard(
            context,
            day: 'Friday',
            challenge: '2km Running',
            isRestDay: false,
          ),
          _buildChallengeCard(
            context,
            day: 'Saturday',
            challenge: '50 Sit Ups',
            isRestDay: false,
          ),
          _buildChallengeCard(
            context,
            day: 'Sunday',
            challenge: 'Rest Day',
            isRestDay: true,
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeCard(
    BuildContext context, {
    required String day,
    required String challenge,
    required bool isRestDay,
  }) {
    bool isCompleted = _challengeStatus[day] ?? false;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  day,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isRestDay) const Icon(Icons.eco, color: Colors.blue),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              challenge,
              style: TextStyle(
                fontSize: 16,
                color: isRestDay ? Colors.blue : Colors.black,
              ),
            ),
            if (!isRestDay)
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isCompleted ? Colors.green : const Color(0xff1ebdf8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      _challengeStatus[day] = !isCompleted;
                    });
                  },
                  child: Text(
                    isCompleted ? 'Completed' : 'Complete',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
