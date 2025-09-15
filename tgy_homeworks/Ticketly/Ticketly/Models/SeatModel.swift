//
//  SeatModel.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import Foundation

struct SeatModel: Hashable {
    
    let number: Int
    var isTaken: Bool
    let isHall: Bool
    var gender: GenderType?
    
    init(number: Int, isTaken: Bool, gender: GenderType? = nil) {
        self.number = number
        self.isTaken = isTaken
        self.isHall = (number == 0)
        self.gender = gender
    }
    
}
