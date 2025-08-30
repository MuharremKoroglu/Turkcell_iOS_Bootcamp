//
//  RhFactorType.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import Foundation

enum RhFactorType: String, CaseIterable {
    
    case positive
    case negative
    
    var rhFactorTitle: String {
        switch self {
        case .positive:
            "Rh+"
        case .negative:
            "Rh-"
        }
    }
    
}
