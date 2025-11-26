//
//  QuizCompletionView.swift
//  QuizApp
//
//  Created by Cesar Giupponi on 26/11/25.
//

import SwiftUI

struct QuizCompletionView: View {

    @Environment(QuizViewModel.self) private var viewModel
    @Binding var showResults: Bool

    var body: some View {
        VStack(spacing: 12) {
            Text("Congratulations, you've completed the quiz!")
                .font(.title)
                .multilineTextAlignment(.center)

            Text("Click below to view your results")
                .font(.subheadline)
                .foregroundStyle(.gray)
        }

        Button {
            showResults.toggle()
        } label: {
            Text("View Results")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(width: 360, height: 52)
                .background(.blue)
                .clipShape(.rect(cornerRadius: 10))
                .padding()
        }

        Button {
            viewModel.restartQuiz()
        } label: {
            Text("Start Over")
                .font(.headline)
        }
    }
}

#Preview {
    @Previewable @State var showResults = false
    QuizCompletionView(showResults: $showResults)
        .environment(QuizViewModel())
}
