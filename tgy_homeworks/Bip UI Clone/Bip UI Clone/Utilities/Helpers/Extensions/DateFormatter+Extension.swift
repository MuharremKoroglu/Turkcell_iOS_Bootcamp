//
//  DateFormatter+Extension.swift
//  Bip UI Clone
//
//  Created by Muharrem Köroğlu on 23.09.2025.
//

import UIKit

extension DateFormatter {
    
    static let shortFormattedDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter
    }()
    
    
}
