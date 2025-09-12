//
//  TripType.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 11.09.2025.
//

import Foundation

enum TripType: CaseIterable {
    case oneWay
    case roundTrip
    
    var title: String {
        switch self {
        case .oneWay:
            "One Way"
        case .roundTrip:
            "Round Trip"
        }
    }
}
