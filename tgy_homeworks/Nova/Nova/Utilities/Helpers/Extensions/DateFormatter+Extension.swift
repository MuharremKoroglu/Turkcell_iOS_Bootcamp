//
//  DateFormatter+Extension.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import Foundation

extension DateFormatter {
    
    static var formattedISODate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current
        formatter.dateFormat = "dd MMM yyyy, HH:mm"
        return formatter
    }()
    
    static let maidenFlightDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        return formatter
    }()
    
    static var formattedMaidenFlightDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM yyyy"
        return formatter
    }()
    
}
