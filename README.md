# Tulu Lipi - Interactive Tulu Script Handwriting & Learning App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.12.2-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.12.2-blue?logo=dart)
![Android](https://img.shields.io/badge/Android-7.0%2B-green?logo=android)
![License](https://img.shields.io/badge/License-MIT-yellow)

**An interactive Flutter application for learning the endangered Tulu script through guided handwriting tracing, audio pronunciation, and structured lessons.**

[Features](#-features) • [Installation](#-installation) • [Usage](#-usage) • [Project Structure](#-project-structure) • [Contributing](#-contributing)

</div>

---

## 📖 About

Tulu Lipi is an educational Android application designed to preserve and promote the endangered **Tulu Script (തുളു ലിപി / ತುಳು ಲಿಪി / Tulu-Tigalari)**. Inspired by modern language-learning pedagogies, this app combines:

- **Interactive finger-stroke tracing** with animated visual guides
- **Native phonetic audio** for accurate pronunciation
- **Structured curriculum** from basic script literacy to graded lessons
- **Gamified assessments** with quizzes and progress tracking
- **Offline-first architecture** for seamless learning anywhere

The app is specifically designed for children, students, and language enthusiasts in the Tulunadu region (coastal Karnataka and northern Kerala) and the global Tulu diaspora.

---

## ✨ Features

### 🖊️ Interactive Tracing Engine
- **Animated stroke guidance** with directional arrows showing exact start points and flow
- **Touch overwriting canvas** for tracing directly over ghosted character glyphs
- **Dynamic brushes** with multi-color modes, rainbow brushes, and responsive eraser tools
- **Stroke accuracy validation** with real-time path distance evaluation and star ratings (1-3 stars)

### 📚 Comprehensive Tulu Character Coverage
- **Swaras (Vowels)** - Foundational vowel glyphs with stroke-by-stroke decomposition
- **Vyanjanas (Consonants)** - Full consonant set categorized by phonetic groups
- **Gunithakshara (Matras)** - Secondary vowel signs combined with base consonants
- **Kootezhuthu (Conjuncts)** - Complex multi-consonant combinations
- **Tulu Numerals** - Traditional and modern numeric characters

### 🔊 Audio-Phonetic Reinforcement
- **Native voiceovers** with high-fidelity studio recordings
- **Interactive sound triggers** on letter selection and stroke completion
- **Word association flashcards** connecting characters to illustrative words and images

### 🎓 Academic Structure
- **Tiered class levels** (Class 1, Class 2, Class 3+) with sequenced lessons
- **Controlled progression** unlocking subsequent units based on mastery
- **Formative quizzes** after every 5 lessons with various question types
- **Summative examinations** with scorecards and answer reviews

### 📄 Offline & Printable Resources
- **100% offline capability** - all content bundled locally
- **PDF worksheet generator** for printable tracing sheets and practice materials
- **Lightweight architecture** optimized for remote and classroom environments

---

## 🚀 Installation

### Prerequisites
- Flutter SDK 3.12.2 or higher
- Dart 3.12.2 or higher
- Android Studio / VS Code with Flutter extension
- Android device/emulator with API level 24+ (Android 7.0+)

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/abhi963007/tulu-lipi-app.git
   cd tulu-lipi-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

4. **Build APK for release**
   ```bash
   flutter build apk --release
   ```

---

## 📱 Usage

### Getting Started

1. **Launch the app** and select a character category (Swaras, Vyanjanas, etc.)
2. **Watch the animated guide** showing the correct stroke sequence
3. **Trace the character** using your finger on the canvas
4. **Listen to audio pronunciation** as you complete each stroke
5. **Earn stars** based on tracing accuracy
6. **Progress through levels** by mastering each character set

### Learning Path

```
Level 1: Swaras (Vowels)
    ↓
Level 2: Vyanjanas (Consonants)
    ↓
Level 3: Gunithakshara (Matras)
    ↓
Level 4: Kootezhuthu (Conjuncts)
    ↓
Level 5: Tulu Numerals
```

---

## 🏗️ Project Structure

```
lib/
├── core/
│   ├── constants/          # App colors, Tulu character data
│   ├── services/           # Audio, PDF, storage, tracing evaluator
│   └── theme/              # App theme configuration
├── models/                 # Data models (Lesson, Quiz, TuluCharacter)
├── screens/                # UI screens
│   ├── curriculum/         # Category grid, lesson levels
│   ├── quiz/               # Quiz interface
│   ├── tracing/            # Handwriting tracing canvas
│   └── worksheets/         # PDF worksheet generation
├── widgets/                # Reusable UI components
│   ├── kid_button.dart
│   ├── star_rating_display.dart
│   └── tulu_app_bar.dart
└── main.dart               # App entry point
```

---

## 🛠️ Tech Stack

| Component | Technology |
|-----------|-----------|
| **Framework** | Flutter 3.12.2 |
| **Language** | Dart 3.12.2 |
| **Platform** | Android (Min SDK 24, Target SDK 34) |
| **Audio** | audioplayers 6.1.0 |
| **PDF Generation** | pdf 3.11.0, printing 5.13.0 |
| **Storage** | shared_preferences 2.3.0, path_provider 2.1.0 |
| **UI** | google_fonts 6.2.0, confetti 0.8.0 |
| **Custom Font** | XmlAlieg(mallige)v1.4.ttf (Tulu Script) |

---

## 🎯 Key Algorithms

### Tracing Validation

Each Tulu letter is defined as an ordered sequence of vector strokes:
```
Letter L = {S₁, S₂, ..., Sₙ}
```

Where each stroke Sᵢ is a parametric Bézier path Pᵢ(t), t ∈ [0, 1].

**Validation Process:**
1. User touch points { (x₁, y₁), (x₂, y₂), ... } are recorded
2. System computes orthogonal distance δₖ from each point to target path
3. If δₖ ≤ tolerance threshold, path fills with active color
4. Completion triggers audio, visual effects, and star rating

---

## 📊 Expected Impact

- **Cultural Preservation** - Modernizes Tulu script literacy for new generations
- **Enhanced Learning** - Combines visual, kinesthetic, and auditory feedback
- **Standardization** - Establishes digital foundation for Tulu education
- **Accessibility** - Offline capability for remote areas with limited internet

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines
- Follow Flutter/Dart style guidelines
- Write clean, documented code
- Test on multiple Android devices if possible
- Ensure offline functionality is maintained

---

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 🙏 Acknowledgments

- **Tulu Language & Script** - Preserved through generations in Tulunadu
- **Native Speakers** - For audio recordings and pronunciation guidance
- **Flutter Community** - For the amazing cross-platform framework
- **OpenType/TrueType Standards** - For custom font rendering support

---

## 📞 Contact

- **Repository:** https://github.com/abhi963007/tulu-lipi-app
- **Issues:** https://github.com/abhi963007/tulu-lipi-app/issues

---

<div align="center">

**Made with ❤️ for preserving Tulu cultural heritage**

[⬆ Back to Top](#tulu-lipi---interactive-tulu-script-handwriting--learning-app)

</div>
