//
//  UpcomingLaunchDetailSectionType.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 13.10.2025.
//

import Foundation

enum UpcomingLaunchDetailSectionType: Int, CaseIterable {
    
    case overview
    case provider
    case rocket
    case mission
    case pad
    case program
    case missionPatch
    
    var sectionTitle: String? {
        switch self {
        case .overview:
            nil
        case .provider:
            "Launch Service Provider"
        case .rocket:
            "Rocket Configuration"
        case .mission:
            "Mission Details"
        case .pad:
            "Pad Details"
        case .program:
            "Program Details"
        case .missionPatch:
            "Mission Patch"
        }
    }
    
}
