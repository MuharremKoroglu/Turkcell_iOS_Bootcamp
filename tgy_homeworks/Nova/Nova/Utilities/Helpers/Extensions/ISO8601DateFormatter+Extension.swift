//
//  DateFormatter+Extension.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 8.10.2025.
//

import Foundation

extension ISO8601DateFormatter {
    
    static var formattedISODate: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        return formatter
    }()
    
}
