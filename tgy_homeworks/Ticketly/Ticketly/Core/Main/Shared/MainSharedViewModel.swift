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
        DateFormatter.departAndReturnDateLongFormat.string(from: tripInformation.departureDate ?? Date())
    }
    
    var formattedReturnDateForBusSelection: String {
        DateFormatter.departAndReturnDateLongFormat.string(from: tripInformation.returnDate ?? Date())
    }
    
}
