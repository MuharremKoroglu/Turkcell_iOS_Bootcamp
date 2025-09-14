//
//  BusModel.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import Foundation

struct BusModel {
    
    var companyName: String
    var companyLogo: String
    var reviewRate: Float
    var type: BusType
    var departureTime: String
    var arrivalTime: String
    var travelTime: String
    var seats: [SeatModel]
    var price: Int
    
    var howManySeatsLeft: Int {
        seats.filter({ !$0.isHall && !$0.isTaken }).count
    }
    
}
