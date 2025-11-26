//
//  QuizAppView.swift
//  quiz-app
//
//  Created by Cesar Giupponi on 26/11/25.
//

import SwiftUI

struct QuizAppView: View {

    let quiz = QuizModel.mockQuiz

    @State private var currentQuestion: Question?
    @State private var selectedAnswer: String?

    init() {
        _currentQuestion = State(initialValue: quiz.questions.first)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(currentQuestion?.prompt ?? "")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Select an answer below")
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 120)
        .padding()

        VStack(alignment: .leading) {
            Text("Question 1 / 6")
                .font(.subheadline)
                .padding(.horizontal)

            Divider()
        }
        .padding(.bottom)

        VStack(spacing: 12) {
            if let currentQuestion {
                ForEach(currentQuestion.choices, id: \.self) { choice in
                    Button {
                        self.selectedAnswer = choice
                    } label: {
                        Text(choice)
                            .padding(.horizontal)
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.black)
                            .frame(width: 360, height: 52)
                            .clipShape(.rect(cornerRadius: 10))
                            .overlay {
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(
                                        selectedAnswer == choice ? .blue : .gray,
                                        lineWidth: selectedAnswer == choice ? 3 : 1
                                    )
                            }
                    }
                }
            }
        }

        Spacer()

        Button {

        } label: {
            Text("Submit")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(width: 360, height: 52)
                .background(.blue)
                .clipShape(.rect(cornerRadius: 10))
        }
        .disabled(selectedAnswer == nil)
        .opacity(selectedAnswer == nil ? 0.5 : 1)
    }
}

#Preview {
    QuizAppView()
}

/* Prompt

    Build a quiz application:
     - Users should be presented with a question that has four potential answers
     - User should be able to select an answer and navigate to the next question until completion
     - Show the question, Number the user is currently on
     - Show a completion view with the option to view results or start quiz over

    Decisions made:
        Architecture:
         - MVVM

*/
