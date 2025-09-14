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
            seats: Constants.generateSeats(for: .twoPlusOne, takenSeatNumbers: [
                1: .male, 6: .female, 9: .female, 15: .male, 20: .male,
                23: .female, 26: .male, 29: .female, 32: .male
            ]),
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
            seats: Constants.generateSeats(for: .twoPlusTwo, takenSeatNumbers: [
                1: .female, 5: .female, 9: .male, 13: .male, 17: .male,
                25: .female, 29: .male, 33: .female, 41: .male, 46: .female
            ]),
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
            seats: Constants.generateSeats(for: .twoPlusOne, takenSeatNumbers: [
                3: .male, 5: .female, 12: .male, 13: .male, 22: .female,
                25: .female, 29: .male, 33: .female, 36: .male, 37: .male, 41: .female, 46: .female
            ]),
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
            seats: Constants.generateSeats(for: .twoPlusOne, takenSeatNumbers: [
                2: .female, 4: .female, 8: .male, 12: .male, 13: .male, 20: .female,
                26: .female, 27: .female, 31: .male, 33: .female, 34: .female, 37: .male, 38: .male, 42: .female, 43: .female
            ]),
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
            seats: Constants.generateSeats(for: .twoPlusTwo, takenSeatNumbers: [
                5: .female, 7: .female, 8: .male, 9: .male, 11: .female, 15: .male, 17: .female,
                23: .female, 26: .male, 27: .male, 30: .female, 33: .female, 34: .female, 35: .male, 39: .female, 40: .female, 44: .male
            ]),
            price: 220
        )
    ]
    
    static func generateSeats(for type: BusType, takenSeatNumbers: [Int: GenderType]) -> [SeatModel] {
        return type.seatLayout.map { number in
            if let gender = takenSeatNumbers[number] {
                return SeatModel(number: number, isTaken: true, gender: gender)
            }
            return SeatModel(number: number, isTaken: false, gender: .unknown)
        }
    }

}

