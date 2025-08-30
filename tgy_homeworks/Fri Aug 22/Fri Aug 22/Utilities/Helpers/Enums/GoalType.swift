//
//  Goal.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import Foundation

enum GoalType: CaseIterable {
    case weightLoss
    case muscleGain
    case endurance
    case generalFitness
    
    var goalTitle: String {
        switch self {
        case .weightLoss:
            "Weight Loss"
        case .muscleGain:
            "Muscle Gain"
        case .endurance:
            "Endurance"
        case .generalFitness:
            "General Fitness"
        }
    }
    
    var goalDescription: String {
        switch self {
        case .weightLoss:
            "Burn fat and slim down."
        case .muscleGain:
            "Build muscle and get stronger."
        case .endurance:
            "Boost stamina and energy."
        case .generalFitness:
            "Stay active and healthy."
        }
    }
    
    var goalEmoji: String {
        switch self {
        case .weightLoss:
            "🔥"
        case .muscleGain:
            "💪"
        case .endurance:
            "🏃‍♂️"
        case .generalFitness:
            "⚡️"
        }
    }
}
