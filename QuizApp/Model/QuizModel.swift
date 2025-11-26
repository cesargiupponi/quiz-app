//
//  QuizModel.swift
//  QuizApp
//
//  Created by Cesar Giupponi on 26/11/25.
//

import Foundation

struct QuizModel {
    let question: [Question]
}

struct Question: Identifiable {
    let id: String = UUID().uuidString
    let prompt: String
    let choices: [String]
    let anwser: [String]
}
