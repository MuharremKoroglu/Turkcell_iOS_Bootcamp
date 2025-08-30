//
//  UserInformationSharedViewModel.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import Foundation
import UIKit

final class UserInformationSharedViewModel {
    
    var userInformation: UserInformationModel = UserInformationModel()
    
    var fullName: String {
        [userInformation.name, userInformation.surname]
            .compactMap { $0 }
            .joined(separator: " ")
    }
    
    var formattedDateOfBirth: String {
        guard let dob = userInformation.dateOfBirth else { return "N/A" }
        let formattedDate = DateFormatter.formatDateToLongVersion.string(from: dob)
        return formattedDate
    }
    
    var bmi: (value: Double, category: String)? {
        guard let weight = userInformation.weight, let height = userInformation.height, height > 0 else {
            return nil
        }
        
        let heightInMeters = Double(height) / 100.0
        let bmiValue = Double(weight) / (heightInMeters * heightInMeters)
        
        let category: String
        switch bmiValue {
        case ..<18.5:
            category = "Underweight"
        case 18.5..<25:
            category = "Normal"
        case 25..<30:
            category = "Overweight"
        default:
            category = "Obese"
        }
        
        return (value: bmiValue, category: category)
    }
    
    var workoutDays: String {
        userInformation.workoutDays?.joined(separator: ", ") ?? "No days selected"
    }
    
}
