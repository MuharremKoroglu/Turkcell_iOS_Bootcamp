//
//  WorkoutInformationViewDelegate.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 29.08.2025.
//

import Foundation

protocol WorkoutInformationViewDelegate: AnyObject {
    func didTapContinueButton(
        workoutGoal: GoalType?,
        workoutDays: [String]?,
        workoutDuration: Int?,
    )
}
