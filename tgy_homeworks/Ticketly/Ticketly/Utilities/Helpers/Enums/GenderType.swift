//
//  GenderType.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import Foundation

enum GenderType {
    
    case male
    case female
    case unknown
    
    var title: String {
        switch self {
        case .male:
            "Male"
        case .female:
            "Female"
        case .unknown:
            "Unknown"
        }
    }
    
}
