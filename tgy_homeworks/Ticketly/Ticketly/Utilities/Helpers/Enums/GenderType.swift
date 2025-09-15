//
//  GenderType.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import Foundation

enum GenderType: CaseIterable {
    
    case male
    case female
    
    var title: String {
        switch self {
        case .male:
            "Male"
        case .female:
            "Female"
        }
    }
    
}
