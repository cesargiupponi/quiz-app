//
//  QuizViewModel.swift
//  QuizApp
//
//  Created by Cesar Giupponi on 26/11/25.
//

import Foundation

@Observable
class QuizViewModel {

    let quiz: QuizModel
    var currentQuestionIndex: Int = 0
    var showQuizCompletion: Bool = false
    private var totalCorrectAnswers: Int = 0

    var totalIncorrectAnswers: Int {
        return quiz.questions.count - totalCorrectAnswers
    }

    var quizSocre: Double {
        return Double(totalCorrectAnswers) / Double(quiz.questions.count) * 100
    }

    var currentQuestion: Question {
        return quiz.questions[currentQuestionIndex]
    }

    init() {
        self.quiz = QuizModel.mockQuiz
    }

    func submitAnswer(_ answer: String) {

        if answer == currentQuestion.answer {
            totalCorrectAnswers += 1
        }

        if currentQuestionIndex < quiz.questions.count - 1 {
            currentQuestionIndex += 1
        } else {
            showQuizCompletion = true
        }
    }

    func restartQuiz() {
        currentQuestionIndex = 0
        totalCorrectAnswers = 0
        showQuizCompletion = false
    }
}
