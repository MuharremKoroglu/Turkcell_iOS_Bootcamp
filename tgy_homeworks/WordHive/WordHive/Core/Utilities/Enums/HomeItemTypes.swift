//
//  HomeItemType.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import Foundation

nonisolated enum HomeItemTypes: Hashable {
    
    case todaysWord(WordModel)
    case trendingWords(ScoredWordModel)
    case confusedWords(ConfusedWordsModel)

}
