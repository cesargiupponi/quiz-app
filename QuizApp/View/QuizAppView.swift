//
//  QuizAppView.swift
//  quiz-app
//
//  Created by Cesar Giupponi on 26/11/25.
//

import SwiftUI

struct QuizAppView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("What is the main function of a View Model in MVVM architecture?")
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
            ForEach(0..<4, id: \.self) { choice in
                Button {
                    
                } label: {
                    Text("Some test answer for now..")
                        .padding(.horizontal)
                        .font(.subheadline)
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(.black)
                        .frame(width: 360, height: 52)
                        .clipShape(.rect(cornerRadius: 10))
                        .overlay {
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(.gray, lineWidth: 1)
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
