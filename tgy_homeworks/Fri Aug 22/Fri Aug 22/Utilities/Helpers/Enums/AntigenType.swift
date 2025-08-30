//
//  AntigenType.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import Foundation

enum AntigenType: CaseIterable {
    
    case a
    case b
    case ab
    case o
    
    var antigenTitle: String {
        switch self {
        case .a:
            "A"
        case .b:
            "B"
        case .ab:
            "AB"
        case .o:
            "0"
        }
    }
    
}
