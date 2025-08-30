//
//  GenderType.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import Foundation

enum GenderType: CaseIterable {
    
    case male
    case female
    case other
    
    var genderTitle: String {
        switch self {
        case .male:
            "Male"
        case .female:
            "Female"
        case .other:
            "Other"
        }
    }
    
}
