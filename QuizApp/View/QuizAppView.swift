//
//  QuizAppView.swift
//  quiz-app
//
//  Created by Cesar Giupponi on 26/11/25.
//

import SwiftUI

struct QuizAppView: View {

    @State private var viewModel = QuizViewModel()
    @State private var selectedAnswer: String?
    @State private var showResultsView: Bool = false

    var body: some View {
        VStack {
            if viewModel.showQuizCompletion {
                QuizCompletionView(showResults: $showResultsView)
                    .environment(viewModel)
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.currentQuestion.prompt)
                        .font(.title2)
                        .fontWeight(.semibold)

                    Text("Select an answer below")
                        .foregroundStyle(.gray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: 120)
                .padding()

                VStack(alignment: .leading) {
                    Text("Question \(viewModel.currentQuestionIndex + 1) / \(viewModel.quiz.questions.count)")
                        .font(.subheadline)
                        .padding(.horizontal)

                    Divider()
                }
                .padding(.bottom)

                VStack(spacing: 12) {
                    ForEach(viewModel.currentQuestion.choices, id: \.self) { choice in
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

                Spacer()

                Button {
                    guard let selectedAnswer else { return }
                    viewModel.submitAnswer(selectedAnswer)
                    self.selectedAnswer = nil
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
        .sheet(isPresented: $showResultsView) {
            QuizResultView()
                .environment(viewModel)
                .presentationDetents([.medium])
        }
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
