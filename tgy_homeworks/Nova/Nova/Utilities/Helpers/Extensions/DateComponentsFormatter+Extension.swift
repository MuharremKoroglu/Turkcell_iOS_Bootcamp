//
//  DateComponentsFormatter+Extension.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import Foundation

extension DateComponentsFormatter {
    
    static var formattedTimerDate: DateComponentsFormatter = {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.day, .hour, .minute, .second]
        formatter.unitsStyle = .abbreviated
        formatter.zeroFormattingBehavior = .pad
        return formatter
    }()
    
}
