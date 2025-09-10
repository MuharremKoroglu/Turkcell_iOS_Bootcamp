//
//  OnboardingType.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import Foundation

enum OnboardingType: String, CaseIterable {
    
    case welcome
    case seat
    case journey
    
    var imageName: String {
        switch self {
        default:
            self.rawValue
        }
    }
    
    var title: String {
        switch self {
        case .welcome:
            return "Welcome to Ticketly"
        case .seat:
            return "Choose Your Seat"
        case .journey:
            return "Your Journey Awaits"
        }
    }
    
    var description: String {
        switch self {
        case .welcome:
            return "Book your bus tickets quickly and easily. Manage your trips without waiting in line or wasting time at the station."
        case .seat:
            return "Pick your preferred seat before you travel. Enjoy comfort and flexibility every time you book."
        case .journey:
            return "Secure your ticket now and start your trip today. Traveling by bus has never been this simple."
        }
    }
    
    var buttonTitle: String {
        switch self {
        case .journey:
            "Get Your Ticket"
        default:
            "Continue"
        }
    }

}
