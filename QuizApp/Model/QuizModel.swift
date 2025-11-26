//
//  QuizModel.swift
//  QuizApp
//
//  Created by Cesar Giupponi on 26/11/25.
//

import Foundation

struct QuizModel {
    let questions: [Question]
}

struct Question: Identifiable {
    let id: String = UUID().uuidString
    let prompt: String
    let choices: [String]
    let answer: String
}

extension QuizModel {
    static let mockQuiz = QuizModel(questions: Question.mockQuestions)
}

extension Question {
    static let mockQuestions: [Question] = [
        Question(
            prompt: "What is the main function of a ViewModel in MVVM architecture?",
            choices: [
                "Handle UI rendering directly",
                "Manage data and business logic for the view",
                "Store user preferences",
                "Perform network requests directly"],
            answer: "Manage data and business logic for the view"
        ),
        Question(
            prompt: "What is the primary language used for iOS development?",
            choices:[
                "Python",
                "Java",
                "Swift",
                "Kotlin"
            ],
            answer:
                "Swift"
        ),
        Question(
            prompt: "Which lifecycle method is called when a SwiftUI view appears on the screen?",
            choices: [
                "onAppear",
                "onTapGesture",
                "onDisappear",
                "viewDidLoad"
            ],
            answer: "onAppear"
        ),
        Question(
            prompt: "Which tool is used to design user interfaces for iOS apps?",
            choices: [
                "Xcode",
                "Android Studio",
                "IntelliJ IDEA",
                "Eclipse"
            ],
            answer: "Xcode"
        ),
        Question(
            prompt: "Which keyword is used to define a constant in Swift?",
            choices: [
                "let",
                "var",
                "const",
                "immutable"
            ],
            answer: "let"
        ),
        Question(
            prompt: "What does the '@State' property wrapper in SwiftUI do?",
            choices: [
                "Manages the state of an ObservableObject",
                "Marks a variable as immutable",
                "Allows the view to own and react to changes in a variable's value",
                "Updates the view's layout when the screen rotates"
            ],
            answer: "Allows the view to own and react to changes in a variable's value"
        )
    ]
}
