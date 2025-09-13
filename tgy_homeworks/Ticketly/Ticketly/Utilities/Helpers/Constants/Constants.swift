//
//  Constants.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 11.09.2025.
//

import Foundation

struct Constants {
    
    static let cities: [String] = [
        "Istanbul",
        "London",
        "Paris",
        "Berlin",
        "Madrid",
        "Rome",
        "Vienna",
        "Amsterdam",
        "Brussels",
        "Copenhagen",
        "Stockholm",
        "Oslo",
        "Helsinki",
        "Warsaw",
        "Prague",
        "Budapest",
        "Zurich",
        "Geneva",
        "Munich",
        "Barcelona",
        "Lisbon",
        "Athens",
        "Dublin",
        "Venice",
        "Edinburgh"
    ]
    
    static let buses: [BusModel] = [
        BusModel(
            companyName: "Greyhound",
            companyLogo: "greyhound_logo",
            reviewRate: 4.5,
            type: .twoPlusOne,
            departureTime: "08:30 AM",
            arrivalTime: "12:45 PM",
            travelTime: "4h 15m",
            price: 120
        ),
        BusModel(
            companyName: "FlixBus",
            companyLogo: "flixbus_logo",
            reviewRate: 4.0,
            type: .twoPlusTwo,
            departureTime: "10:00 AM",
            arrivalTime: "02:30 PM",
            travelTime: "4h 30m",
            price: 210
        ),
        BusModel(
            companyName: "Megabus",
            companyLogo: "megabus_logo",
            reviewRate: 4.3,
            type: .twoPlusOne,
            departureTime: "01:15 PM",
            arrivalTime: "05:00 PM",
            travelTime: "3h 45m",
            price: 170
        ),
        BusModel(
            companyName: "Eurolines",
            companyLogo: "eurolines_logo",
            reviewRate: 4.7,
            type: .twoPlusOne,
            departureTime: "03:45 PM",
            arrivalTime: "08:30 PM",
            travelTime: "4h 45m",
            price: 135
        ),
        BusModel(
            companyName: "Ally Bus",
            companyLogo: "ally_bus_logo",
            reviewRate: 4.2,
            type: .twoPlusTwo,
            departureTime: "06:00 PM",
            arrivalTime: "10:00 PM",
            travelTime: "4h 00m",
            price: 220
        )
    ]

}

