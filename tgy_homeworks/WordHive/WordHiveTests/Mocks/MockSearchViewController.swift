//
//  MockSearchViewController.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import Foundation
@testable import WordHive

final class MockSearchViewController: SearchViewControllerProtocol {

    var displayRecentSearchesCallCount = 0
    var displayedRecentSearches: [String]?

    func displayRecentSearches(_ searches: [String]) {
        displayRecentSearchesCallCount += 1
        displayedRecentSearches = searches
    }

    func reset() {
        displayRecentSearchesCallCount = 0
        displayedRecentSearches = nil
    }
}

