//
//  SearchDetailSectionType.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 8.11.2025.
//

import Foundation

enum SearchDetailSectionTypes: Int {
    
    case filters
    case meanings
    case synonyms
    case antonyms
    
    var title: String {
        switch self {
        case .filters:
            return ""
        case .meanings:
            return "Meanings"
        case .synonyms:
            return "Synonyms"
        case .antonyms:
            return "Antonyms"
        }
    }
    
}
