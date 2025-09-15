//
//  DateFormatter+Extension.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 11.09.2025.
//

import Foundation

extension DateFormatter {
    
    static let shortFormatDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy"
        return formatter
    }()
    
    static let longFormatDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM yyyy"
        return formatter
    }()
    
    
}
