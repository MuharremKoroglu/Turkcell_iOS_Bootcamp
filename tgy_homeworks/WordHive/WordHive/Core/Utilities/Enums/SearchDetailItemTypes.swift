//
//  SearchDetailItemType.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 8.11.2025.
//

import Foundation

nonisolated enum SearchDetailItemTypes: Hashable {
    
    case filter(FilterItem)
    case meaning(MeaningItem)
    case relatedWord(ScoredWordModel)
    
}
