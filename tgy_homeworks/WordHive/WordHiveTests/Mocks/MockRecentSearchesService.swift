//
//  MockRecentSearchesService.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import Foundation
@testable import WordHive

final class MockRecentSearchesService: RecentSearchesServiceProtocol {

    private var searches: [String] = []
    private let maxCount = 5
    
    var getRecentSearchesCallCount = 0
    var addSearchCallCount = 0
    var lastAddedSearch: String?

    func getRecentSearches() -> [String] {
        getRecentSearchesCallCount += 1
        return searches
    }
    
    func addSearch(_ word: String) {
        addSearchCallCount += 1
        lastAddedSearch = word
        
        let trimmedWord = word.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedWord.isEmpty else { return }
        
        searches.removeAll { $0.lowercased() == trimmedWord.lowercased() }
        searches.insert(trimmedWord, at: 0)
        
        if searches.count > maxCount {
            searches = Array(searches.prefix(maxCount))
        }
    }

    func setSearches(_ searches: [String]) {
        self.searches = searches
    }
    
    func reset() {
        searches = []
        getRecentSearchesCallCount = 0
        addSearchCallCount = 0
        lastAddedSearch = nil
    }
}

