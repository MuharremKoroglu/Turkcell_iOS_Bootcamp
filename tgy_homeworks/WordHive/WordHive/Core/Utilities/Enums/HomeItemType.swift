//
//  HomeItemType.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import Foundation

nonisolated enum HomeItemType: Hashable {
    
    case todaysWord(WordModel)
    case trendingWords(ScoredWordModel)
    case confusedWords(ConfusedWordsModel)

}
