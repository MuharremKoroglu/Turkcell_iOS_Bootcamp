//
//  ErrorTypes.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 9.11.2025.
//

import Foundation

enum EmptyViewTypes {
    
    case loadingDataFailed
    case loadingSearchWordFailed
    
    var title: String {
        return "Something Went Wrong"
    }
    
    var description: String {
        switch self {
        case .loadingDataFailed:
            "We encountered a problem loading data. Please try again later."
        case .loadingSearchWordFailed:
            "We can't find the word you're looking for right now. Please try again later."
        }
    }
    
}
