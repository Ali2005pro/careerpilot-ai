# CareerPilot AI 🚀

> An AI-powered career success app built with Flutter

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

---

## 📱 About

CareerPilot AI is a cross-platform mobile app that helps job seekers land their dream jobs using the power of Artificial Intelligence. From building professional resumes to tracking job applications — everything in one place.

---

## ✨ Features

| Feature | Description |
|--------|-------------|
| 🤖 AI Resume Builder | Generate ATS-friendly resumes using AI |
| 📝 Cover Letter Generator | Write compelling cover letters instantly |
| 📊 ATS Score Checker | Check how well your resume matches a job |
| 💼 Application Tracker | Track all job applications in one place |
| 🔐 Firebase Auth | Secure login and registration |
| 💾 Local Storage | Data saved permanently on device |
| 🎨 Beautiful UI | Modern and professional design |
| 📱 Cross Platform | Works on Android and Windows |

---

## 📸 Screenshots

| Splash | Welcome | Dashboard |
|--------|---------|-----------|
| ![Splash](screenshots/splash.png) | ![Welcome](screenshots/welcome.png) | ![Dashboard](screenshots/dashboard.png) |

| Resume Builder | Cover Letter | ATS Checker |
|---------------|--------------|-------------|
| ![Resume](screenshots/resume.png) | ![Cover](screenshots/cover.png) | ![ATS](screenshots/ats.png) |

---

## 🛠️ Tech Stack

- **Flutter** — Cross-platform UI framework
- **Firebase Auth** — User authentication
- **Groq AI** — Fast AI text generation
- **Shared Preferences** — Local data storage
- **HTTP** — REST API calls
- **Image Picker** — Profile picture selection

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0+)
- Android Studio or VS Code
- Firebase account
- Groq API key (free at [console.groq.com](https://console.groq.com))

### Installation

1. **Clone the repository**
```bash
   git clone https://github.com/YOUR_USERNAME/careerpilot-ai.git
   cd careerpilot-ai
```

2. **Install dependencies**
```bash
   flutter pub get
```

3. **Set up Firebase**
   - Create a project at [console.firebase.google.com](https://console.firebase.google.com)
   - Enable Email/Password authentication
   - Run `flutterfire configure`

4. **Add your Groq API key**
   - Get a free key at [console.groq.com](https://console.groq.com)
   - Add it in these files:
     - `lib/screens/resume/resume_screen.dart`
     - `lib/screens/cover_letter/cover_letter_screen.dart`
     - `lib/screens/ats/ats_screen.dart`

5. **Run the app**
```bash
   flutter run
```

---

## 📂 Project Structure