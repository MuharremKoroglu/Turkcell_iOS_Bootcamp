//
//  HomeSectionType.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import Foundation

enum HomeSectionType: Int, CaseIterable {
    
    case latestNews
    case upcomingLaunches
    case missions
    case astronauts
    case upcomingEvents
    
    var title: String {
        switch self {
        case .latestNews:
            "News"
        case .upcomingLaunches:
            "Upcoming Launches"
        case .missions:
            "Misson Patches"
        case .astronauts:
            "Astronauts"
        case .upcomingEvents:
            "Upcoming Events"
        }
    }
    
}
