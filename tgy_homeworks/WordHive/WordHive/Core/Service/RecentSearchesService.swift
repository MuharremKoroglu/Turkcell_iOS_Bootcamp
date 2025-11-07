//
//  RecentSearchesService.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import Foundation

protocol RecentSearchesServiceProtocol {
    func getRecentSearches() -> [String]
    func addSearch(_ word: String)
}

final class RecentSearchesService: RecentSearchesServiceProtocol {
    
    private let key = "RecentSearches"
    private let maxCount = 5
    
    func getRecentSearches() -> [String] {
        return UserDefaults.standard.stringArray(forKey: key) ?? []
    }
    
    func addSearch(_ word: String) {
        
        let trimmedWord = word.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedWord.isEmpty else { return }
        
        var searches = getRecentSearches()
        
        searches.removeAll { $0.lowercased() == trimmedWord.lowercased() }
        
        searches.insert(trimmedWord, at: 0)
        
        if searches.count > maxCount {
            searches = Array(searches.prefix(maxCount))
        }
        
        UserDefaults.standard.set(searches, forKey: key)
        
    }
    
}
