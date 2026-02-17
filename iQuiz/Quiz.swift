//
//  Quiz.swift
//  iQuiz
//
//  In-memory quiz topic model. Will be replaced with HTTP-fetched data in Part 2.
//

import UIKit

struct Quiz {
    let title: String       // Up to 30 characters for display
    let description: String  // Short description sentence
    let iconName: String    // SF Symbol or asset name for icon
}

/// In-memory quiz topics for Part 1 testing.
enum QuizRepository {
    static var quizzes: [Quiz] = [
        Quiz(
            title: "Mathematics",
            description: "Test your math skills with numbers and equations.",
            iconName: "function"
        ),
        Quiz(
            title: "Marvel Super Heroes",
            description: "How well do you know Earth's mightiest heroes?",
            iconName: "star.fill"
        ),
        Quiz(
            title: "Science",
            description: "Explore biology, chemistry, and physics.",
            iconName: "atom"
        )
    ]
}
