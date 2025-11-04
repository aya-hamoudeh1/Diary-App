# 📝 Memories Recorder App

An elegant and simple diary and journal application built with Flutter. It allows users to record their daily thoughts and experiences and keep them securely on their device.

## ✨ Key Features

- **🔐 Secure User Authentication:** Integrated login and registration system.
- **🔑 Password Recovery:** UI flow for password recovery.
- **✍️ Memory Management:** Easily add, view, edit, and delete diary entries.
- **👤 Profile Management:** Update user information like username, email, and password.
- **🗑️ Account Deletion:** Option to delete the account with a 15-day grace period to reverse the decision.
- **🎨 Attractive UI:** Clean and modern design focused on user experience.
- **🗄️ Local Storage:** All data is stored locally on the device using an SQLite database to ensure privacy.
- **📱 Responsive Design:** Works well on various screen sizes.

## 🛠️ Tech Stack

- **Framework:** [Flutter](https://flutter.dev/)
- **Language:** [Dart](https://dart.dev/)
- **State Management:** [Provider](https://pub.dev/packages/provider)
- **Database:** [sqflite](https://pub.dev/packages/sqflite)
- **Forms:** [reactive_forms](https://pub.dev/packages/reactive_forms)
- **Routing:** [fluro](https://pub.dev/packages/fluro)
- **Icons & Assets:** [flutter_svg](https://pub.dev/packages/flutter_svg)

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

**1. Prerequisites:**
   - Make sure you have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed on your machine.

**2. Clone the repository:**
   ```bash
   git clone https://github.com/your-username/diary_app.git
   ```
   *(Don't forget to change `your-username` to your actual GitHub username)*

**3. Navigate to the project directory:**
   ```bash
   cd diary_app
   ```

**4. Install dependencies:**
   ```bash
   flutter pub get
   ```

**5. Run the app:**
   ```bash
   flutter run
   ```

## 📂 Project Structure

The project is organized following a clear, feature-based architecture to facilitate maintenance and development:

```
lib/
├── core/           # Shared files (Widgets, Constants, Router, etc.)
├── data/           # Data layer (Database, Models, Repositories)
├── features/       # Main app features (Authentication, Diary, Profile, etc.)
│   ├── auth/
│   ├── diary/
│   ├── home/
│   └── profile/
└── main.dart       # App entry point
```

---
Happy coding!
