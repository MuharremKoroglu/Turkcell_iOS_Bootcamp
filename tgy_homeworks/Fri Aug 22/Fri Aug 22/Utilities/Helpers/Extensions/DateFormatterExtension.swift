//
//  DateFormatterExtension.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 30.08.2025.
//

import Foundation

extension DateFormatter {
    
    static let formatDateToLongVersion: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM yyyy"
        return formatter
    }()
    
}
