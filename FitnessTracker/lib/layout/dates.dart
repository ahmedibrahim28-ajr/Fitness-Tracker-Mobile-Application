import 'package:fitness_tracker/helpers.dart';
import 'package:flutter/material.dart';

class Dates extends StatelessWidget {
  const Dates({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final dateBoxWidth = screenWidth / 7; // Divide by number of days to show (7)

    List<DateBox> dateBoxes = [];
    DateTime date = DateTime.now().subtract(const Duration(days: 3));

    for (int i = 0; i < 7; i++) {
      dateBoxes.add(
        DateBox(
          date: date,
          active: i == 3,
          width: dateBoxWidth,
          onTap: () {

          },
        ),
      );
      date = date.add(const Duration(days: 1));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              'Workout Schedule',
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: dateBoxes,
            ),
          ),
        ],
      ),
    );
  }
}

class DateBox extends StatelessWidget {
  final bool active;
  final DateTime date;
  final double width;
  final VoidCallback onTap;

  const DateBox({
    Key? key,
    this.active = false,
    required this.date,
    required this.width,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          gradient: active
              ? const LinearGradient(
                  colors: [
                    Color(0xff92e2ff),
                    Color(0xff1ebdf8),
                  ],
                  begin: Alignment.topCenter,
                )
              : null,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active ? Colors.transparent : const Color(0xffe1e1e1),
          ),
        ),
        child: DefaultTextStyle.merge(
          style: active ? const TextStyle(color: Colors.white) : null,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                daysOfWeek[date.weekday]!,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                date.day.toString().padLeft(2, '0'),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
