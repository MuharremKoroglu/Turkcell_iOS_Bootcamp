//
//  ConfusedWordError.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 5.11.2025.
//

import Foundation

enum InteratorErrorTypes: Error {
    case failedToFetchTodaysWord
    case noHomophoneFound(word: String)
    case noDefinitionFound(word: String)
    case failedToFetchSearchedWord
}
