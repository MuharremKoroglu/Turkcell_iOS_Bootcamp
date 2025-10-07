//
//  OnboardingType.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 7.10.2025.
//

import Foundation

enum OnboardingType: String, CaseIterable {
    
    case firstPage
    case secondPage
    case thirdPage
    
    var imageName: String {
        switch self {
        default:
            self.rawValue
        }
    }
    
    var title: String {
        switch self {
        case .firstPage:
            "Explore the Cosmos"
        case .secondPage:
            "Track Every Launch"
        case .thirdPage:
            "Meet the Astronauts"
        }
    }
    
    var description: String {
        switch self {
        case .firstPage:
            "Stay updated with the latest cosmic events, missions, and discoveries from across the galaxy."
        case .secondPage:
            "Track every upcoming launch, follow live countdowns, and explore detailed mission insights."
        case .thirdPage:
            "Discover the astronauts behind each mission and the remarkable stories that define their journeys."
        }
    }

    
}
