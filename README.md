# 🏃‍♂️ FitnessTracker Mobile Application

A comprehensive and interactive mobile application built with **Flutter** and **Firebase**, designed to help users track their fitness journeys, achieve their health goals, and connect with a lively community.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/firebase-%23039BE5.svg?style=for-the-badge&logo=firebase)

---

## ✨ Key Features

This application offers a highly engaging suite of features developed to promote a healthy lifestyle:

*   **Secure Authentication:** User login and registration powered by **Firebase Authentication** for a safe and persistent session.
*   **Home Dashboard:** An intuitive dashboard providing a swift overview of your daily progress, statistics, and customized goals.
*   **Detailed Analytics:** Interactive and visually appealing charts (powered by `fl_chart`) to visualize your workout history and performance trends over time.
*   **Exercise Search & Library:** Search for specific exercises and view detailed information, including instructional videos and form guides using `video_player`.
*   **Meal Planning:** Keep track of your diet with integrated meal planning features.
*   **Fitness Challenges:** Stay motivated by participating in various fitness challenges tailored to different intensity levels.
*   **Social Feed:** Connect with the community! Share your milestones, post updates, and engage with other fitness enthusiasts.
*   **Customizable Profiles:** Edit and manage your personal user profile, fitness goals, and preferences safely and seamlessly.

## 🛠️ Technology Stack

*   **Frontend Framework:** Flutter (Dart)
*   **Backend & Database:** Firebase (Authentication, Cloud Firestore, Firebase Storage)
*   **State Management & Utilities:** GetIt / Provider / Cubit (or standard state approaches)
*   **Notable Plugins:**
    *   `fl_chart` for informative data visualization.
    *   `video_player` for rich media instruction.
    *   `image_picker` / `file_picker` for media uploads to the social feed.
    *   `shared_preferences` for local data caching.

## 📁 Project Structure

The codebase is organized in a clean and fully scalable architecture:

```text
lib/
├── models/         # Data models and structures
├── layout/         # Core layout wrappers and navigation
├── modules/        # Feature-driven modules
│   ├── auth/       # Login and Registration logic
│   ├── home/       # Main dashboard experience
│   ├── details/    # Exercise and specific statistic details
│   ├── meal_plan/  # Diet tracker and meal planning
│   ├── Challenges/ # Available fitness challenges
│   ├── social/     # Community feed, including add_post capabilities
│   ├── search_bar/ # Search utility for exercises
│   └── profile/    # User information and edit views
└── shared/         # Common widgets, styles, and utilities
```

## 🚀 Getting Started

Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

*   Install the [Flutter SDK](https://flutter.dev/docs/get-started/install).
*   Set up a Mobile IDE (Android Studio, VS Code, or IntelliJ).
*   Create a [Firebase Project](https://console.firebase.google.com/) and register both Android and iOS applications within the project.

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/your-username/FitnessTracker-mobile-application.git
    cd FitnessTracker-mobile-application/FitnessTracker
    ```

2.  **Fetch Flutter dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Firebase Configuration:**
    *   **Android:** Download the `google-services.json` file from your Firebase console and place it inside `android/app/`.
    *   **iOS:** Download the `GoogleService-Info.plist` file and place it inside the `ios/Runner/` directory using Xcode.
    *   *(Alternatively, if utilizing `flutterfire_cli`)* Run `flutterfire configure` to generate the `firebase_options.dart` file automatically.

4.  **Run the application:**
    ```bash
    flutter run
    ```

## 🤝 Contributing

Contributions, issues, and feature requests are always welcome! Feel free to check out the [issues page](https://github.com/your-username/FitnessTracker-mobile-application/issues) if you want to contribute to this healthy community.

## 📝 License

This project is open-source and available under the strictly informational context. See the LICENSE file for details.