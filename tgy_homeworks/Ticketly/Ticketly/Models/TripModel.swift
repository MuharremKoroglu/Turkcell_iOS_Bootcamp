//
//  TripModel.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import Foundation

struct TripModel {
    
    var type: TripType?
    var departure: String?
    var destination: String?
    var departureDate: Date?
    var returnDate: Date?
    var bus: BusModel?
    var selectedSeats: Set<SeatModel>?
    var totalPrice: Int?
    var passengers: [PassengerModel]?
    
}
