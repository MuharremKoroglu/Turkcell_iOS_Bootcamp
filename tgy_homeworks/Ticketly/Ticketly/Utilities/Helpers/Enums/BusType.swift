//
//  BusType.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import Foundation

enum BusType {
    
    case twoPlusOne
    case twoPlusTwo
    
    var title: String {
        switch self {
        case .twoPlusOne:
            "2+1"
        case .twoPlusTwo:
            "2+2"
        }
    }
    
    var totalSeats: Int {
        switch self {
        case .twoPlusOne:
            40
        case .twoPlusTwo:
            46
        }
        
    }
    
    var numberOfColumns: Int {
        switch self {
        case .twoPlusOne:
            return 4
        case .twoPlusTwo:
            return 5
        }
    }
    
    var seatLayout: [Int] {
        switch self {
        case .twoPlusOne:
            [
                1, 0, 2, 3,
                4, 0, 5, 6,
                7, 0, 8, 9,
                10, 0, 11, 12,
                13, 0, 14, 15,
                16, 0, 17, 18,
                19, 0, 20, 21,
                22, 0, 0, 0,
                23, 0, 24, 25,
                26, 0, 27, 28,
                29, 0, 30, 31,
                32, 0, 33, 34,
                35, 0, 36, 37,
                38, 0, 39, 40,
            ]
        case .twoPlusTwo:
            [
                1, 2, 0, 3, 4,
                5, 6, 0, 7, 8,
                9, 10, 0, 11, 12,
                13, 14, 0, 15, 16,
                17, 18, 0, 19, 20,
                21, 22, 0, 0, 0,
                23, 24, 0, 25, 26,
                27, 28, 0, 29, 30,
                31, 32, 0, 33, 34,
                35, 36, 0, 37, 38,
                39, 40, 0, 41, 42,
                43, 44, 0, 45, 46,
            ]
        }
    }

}
