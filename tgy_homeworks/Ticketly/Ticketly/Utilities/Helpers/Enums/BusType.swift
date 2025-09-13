//
//  BusType.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import Foundation

enum BusType {
    
    case twoPlusOne
    case twoPlusTwo
    
    var title: String {
        switch self {
        case .twoPlusOne:
            "2+1"
        case .twoPlusTwo:
            "2+2"
        }
    }

}
