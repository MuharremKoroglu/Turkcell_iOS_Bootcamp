//
//  MainSharedViewModel.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 13.09.2025.
//

import Foundation

class MainSharedViewModel {
    
    var tripInformation: TripModel = TripModel()
    
    var formattedDepartureDateForBusSelection: String {
        DateFormatter.longFormatDate.string(from: tripInformation.departureDate ?? Date())
    }
    
    var formattedReturnDateForBusSelection: String {
        DateFormatter.longFormatDate.string(from: tripInformation.returnDate ?? Date())
    }
    
    var reservedSeatsText: String {
        let seatCount = tripInformation.selectedSeats?.count
        return seatCount == 1 ? "1 Seat Reserved" : "\(seatCount ?? 0) Seats Reserved"
    }
    
    var saveTicketButtonTitle: String {
        tripInformation.passengers?.count == 1 ? "Save Your Ticket" : "Save Your Tickets"
    }
    
}
