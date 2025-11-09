//
//  HomeSectionType.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import Foundation

enum HomeSectionTypes: Int, CaseIterable {
    
    case todaysWord
    case trendingWords
    case confusedWords
    
    var title: String {
        switch self {
        case .todaysWord:
            "Today's Word"
        case .trendingWords:
            "Trending Words"
        case .confusedWords:
            "Confused Words"
        }
    }
    
}
