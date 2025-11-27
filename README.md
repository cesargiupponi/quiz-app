# Quiz App 📱

A modern iOS quiz application built with SwiftUI, featuring a clean MVVM architecture and an intuitive user interface.

## Features ✨

- **Multiple Choice Questions**: Answer questions with four possible choices
- **Progress Tracking**: See your current question number and total questions
- **Score Calculation**: Automatic scoring with percentage calculation
- **Results View**: Detailed statistics showing correct and incorrect answers
- **Quiz Restart**: Option to restart the quiz after completion
- **Modern UI**: Clean and intuitive SwiftUI interface

## Screenshots 📸

### Quiz Question View
|   |   |
|---|---|
|   |   |
|Image|Description|
|<img src="screenshots/quiz-question.png" alt="Quiz Question View"/> | The main quiz interface showing a question with multiple choice answers|

### Quiz Completion View
|   |   |
|---|---|
|   |   |
|Image|Description|
<img src="screenshots/quiz-completion.png" alt="Quiz Question View"/> | Completion screen displayed after finishing all questions

### Quiz Results View
|   |   |
|---|---|
|   |   |
|Image|Description|
<img src="screenshots/quiz-results.png" alt="Quiz Question View"/> | Detailed results showing score percentage and statistics

## Architecture 🏗️

This app follows the **MVVM (Model-View-ViewModel)** architecture pattern:

- **Model**: `QuizModel.swift` - Contains the quiz data structure and mock questions
- **View**: 
  - `QuizAppView.swift` - Main quiz interface
  - `QuizCompletionView.swift` - Completion screen
  - `QuizResultView.swift` - Results display
- **ViewModel**: `QuizViewModel.swift` - Manages quiz state, scoring, and navigation logic

## Requirements 📋

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## Installation 🚀

1. Clone the repository:
```bash
git clone https://github.com/yourusername/quiz-app.git
cd quiz-app
```

2. Open the project in Xcode:
```bash
open QuizApp.xcodeproj
```

3. Build and run the project (⌘R) or select a simulator/device and click Run

## Usage 📖

1. Launch the app on your iOS device or simulator
2. Read the question carefully
3. Select one of the four answer choices
4. Tap "Submit" to proceed to the next question
5. Continue until all questions are answered
6. View your results and statistics
7. Optionally restart the quiz to try again

## Project Structure 📁

```
QuizApp/
├── Model/
│   └── QuizModel.swift          # Quiz data models and mock questions
├── View/
│   ├── QuizAppView.swift        # Main quiz interface
│   ├── QuizCompletionView.swift # Completion screen
│   └── QuizResultView.swift     # Results display
├── ViewModel/
│   └── QuizViewModel.swift      # Quiz logic and state management
└── QuizApp.swift                # App entry point
```

## Technologies Used 🛠️

- **SwiftUI**: Modern declarative UI framework
- **Swift**: Programming language
- **MVVM Pattern**: Architecture for separation of concerns
- **Observable**: Swift 5.9+ observation framework for reactive updates

## Future Enhancements 🔮

- [ ] Add more quiz categories
- [ ] Implement timer functionality
- [ ] Add difficulty levels
- [ ] Support for custom quizzes
- [ ] Dark mode optimization
- [ ] Animations and transitions
- [ ] Sound effects and haptic feedback

## License 📄

This project is open source and available under the MIT License.

## Author 👤

Created by Cesar Giupponi
