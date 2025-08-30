//
//  UserInformationModel.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import Foundation
import UIKit

struct UserInformationModel {
    
    var image: UIImage?
    var name: String?
    var surname: String?
    var gender: GenderType?
    var dateOfBirth: Date?
    var phoneNumber: String?
    var email: String?
    var homeAddress: String?
    var height: Int?
    var weight: Int?
    var antigenType: AntigenType?
    var rhFactor: RhFactorType?
    var medicalHistory: String?
    var workoutGoal: GoalType?
    var workoutDays: [String]?
    var workoutDuration: Int?
    
}
