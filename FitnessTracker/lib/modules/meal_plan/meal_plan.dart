import 'package:flutter/material.dart';

class MealPlanPage extends StatelessWidget {
  const MealPlanPage({Key? key}) : super(key: key);

  // Meal data for each day (snacks removed)
  static final List<Meal> _mondayMeals = [
    Meal(
        time: 'Breakfast',
        name: 'Quinoa Breakfast Bowl',
        accompaniments: ['Orange Juice', 'Greek Yogurt']),
    Meal(time: 'Lunch', name: 'Salmon Roll Ups', accompaniments: ['Orange']),
    Meal(
        time: 'Dinner',
        name: 'Chicken Thighs with Tomatoes & Feta',
        accompaniments: ['Simple Side Salad', 'Brown Rice']),
  ];

  static final List<Meal> _tuesdayMeals = [
    Meal(
        time: 'Breakfast',
        name: 'Oatmeal',
        accompaniments: ['Banana', 'Almond Butter']),
    Meal(
        time: 'Lunch',
        name: 'Quinoa Salad',
        accompaniments: ['Cucumber', 'Feta Cheese']),
    Meal(
        time: 'Dinner',
        name: 'Grilled Shrimp',
        accompaniments: ['Wild Rice', 'Zucchini']),
  ];

  static final List<Meal> _wednesdayMeals = [
    Meal(
        time: 'Breakfast',
        name: 'Smoothie Bowl',
        accompaniments: ['Spinach', 'Mixed Berries']),
    Meal(
        time: 'Lunch',
        name: 'Chicken Caesar Wrap',
        accompaniments: ['Whole Grain Wrap']),
    Meal(
        time: 'Dinner',
        name: 'Turkey Meatballs',
        accompaniments: ['Whole Wheat Pasta', 'Marinara Sauce']),
  ];

  static final List<Meal> _thursdayMeals = [
    Meal(
        time: 'Breakfast',
        name: 'Egg White Omelette',
        accompaniments: ['Spinach', 'Mushrooms']),
    Meal(
        time: 'Lunch',
        name: 'Tuna Salad',
        accompaniments: ['Mixed Greens', 'Whole Grain Crackers']),
    Meal(
        time: 'Dinner',
        name: 'Grilled Steak',
        accompaniments: ['Sweet Potato', 'Green Beans']),
  ];

  static final List<Meal> _fridayMeals = [
    Meal(
        time: 'Breakfast',
        name: 'Whole Grain Pancakes',
        accompaniments: ['Maple Syrup', 'Mixed Berries']),
    Meal(
        time: 'Lunch',
        name: 'Grilled Chicken Sandwich',
        accompaniments: ['Whole Wheat Bread', 'Avocado']),
    Meal(
        time: 'Dinner',
        name: 'Baked Cod',
        accompaniments: ['Mashed Cauliflower', 'Roasted Carrots']),
  ];

  static final List<Meal> _saturdayMeals = [
    Meal(
        time: 'Breakfast',
        name: 'Avocado Toast',
        accompaniments: ['Eggs', 'Cherry Tomatoes']),
    Meal(
        time: 'Lunch',
        name: 'Grilled Chicken Salad',
        accompaniments: ['Mixed Greens', 'Balsamic Dressing']),
    Meal(
        time: 'Dinner',
        name: 'Beef Stir Fry',
        accompaniments: ['Brown Rice', 'Broccoli']),
  ];

  static final List<Meal> _sundayMeals = [
    Meal(
        time: 'Breakfast',
        name: 'Greek Yogurt Parfait',
        accompaniments: ['Granola', 'Mixed Berries']),
    Meal(
        time: 'Lunch',
        name: 'Turkey Wrap',
        accompaniments: ['Whole Wheat Tortilla', 'Spinach']),
    Meal(
        time: 'Dinner',
        name: 'Baked Salmon',
        accompaniments: ['Quinoa', 'Asparagus']),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Plan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildWeekSelector(),
            const SizedBox(height: 20),
            _buildDayCard('Monday', _mondayMeals),
            _buildDayCard('Tuesday', _tuesdayMeals),
            _buildDayCard('Wednesday', _wednesdayMeals),
            _buildDayCard('Thursday', _thursdayMeals),
            _buildDayCard('Friday', _fridayMeals),
            _buildDayCard('Saturday', _saturdayMeals),
            _buildDayCard('Sunday', _sundayMeals),
          ],
        ),
      ),
    );
  }

  Widget _buildWeekSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: [
          Text('This Week',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Icon(Icons.chevron_right),
          Text('Nutrition View', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildDayCard(String day, List<Meal> meals) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              day,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...meals.map((meal) => _buildMealItem(meal)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildMealItem(Meal meal) {
    String imagePath = _getMealImage(meal.time);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              meal.time!,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color:Color(0xFFc62721),
              ),
            ),
          ),
          Container(
            height: 150,
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
            margin: const EdgeInsets.only(bottom: 8),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• '),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meal.name,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    if (meal.accompaniments.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: meal.accompaniments
                              .map((item) => Text(
                                    '+ $item',
                                    style: const TextStyle(color: Colors.grey),
                                  ))
                              .toList(),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getMealImage(String? mealTime) {
    switch (mealTime!.toLowerCase()) {
      case 'breakfast':
        return 'assets/breakfast.jpg';
      case 'lunch':
        return 'assets/lunch.jpg';
      case 'dinner':
        return 'assets/dinner.jpg';
      default:
        return 'assets/default.jpg';
    }
  }
}

class Meal {
  final String? time;
  final String name;
  final List<String> accompaniments;

  Meal({
    required this.time,
    required this.name,
    this.accompaniments = const [],
  });
}
