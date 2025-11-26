//
//  QuizResultView.swift
//  QuizApp
//
//  Created by Cesar Giupponi on 26/11/25.
//

import SwiftUI

struct QuizResultView: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(QuizViewModel.self) private var viewModel

    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                HStack {
                    Text("You scored")
                        .foregroundStyle(.white.opacity(0.87))

                    Spacer()

                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.white)
                            .imageScale(.large)
                    }
                }

                Text(String(format: "%.0f%%", viewModel.quizSocre))
                    .font(.system(size: 80, weight: .bold))
                    .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .frame(height: 200)
            .background(.blue)

            Text("Statistics")
                .font(.title)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()

            HStack {
                Text("Correct Answers")
                    .fontWeight(.semibold)

                Spacer()

                Text("\(viewModel.totalCorrectAnswers) / \(viewModel.quiz.questions.count)")
            }
            .font(.headline)
            .padding(.horizontal)
            .frame(width: 360, height: 64)
            .background(Color(.systemGroupedBackground))
            .clipShape(.rect(cornerRadius: 10))

            HStack {
                Text("Incorrect Answers")
                    .fontWeight(.semibold)

                Spacer()

                Text("\(viewModel.totalIncorrectAnswers) / \(viewModel.quiz.questions.count)")
                    .foregroundStyle(.red)
            }
            .font(.headline)
            .padding(.horizontal)
            .frame(width: 360, height: 64)
            .background(Color(.systemGroupedBackground))
            .clipShape(.rect(cornerRadius: 10))

            Spacer()
        }
    }
}

#Preview {
    QuizResultView()
        .environment(QuizViewModel())
}
