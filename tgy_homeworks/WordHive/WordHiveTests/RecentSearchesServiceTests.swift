//
//  RecentSearchesServiceTests.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import XCTest
@testable import WordHive

final class RecentSearchesServiceTests: XCTestCase {

    var sut: RecentSearchesService!
    let serviceKey = "RecentSearches"

    override func setUp() {
        super.setUp()

        UserDefaults.standard.removeObject(forKey: serviceKey)

        sut = RecentSearchesService()
    }
    
    override func tearDown() {

        UserDefaults.standard.removeObject(forKey: serviceKey)
        sut = nil
        super.tearDown()
    }

    func testGetRecentSearches_WithNoData_ShouldReturnEmptyArray() {

        let result = sut.getRecentSearches()

        XCTAssertTrue(result.isEmpty, "Should return empty array when no data exists")
    }

    func testAddSearch_ShouldAddWordToRecentSearches() {

        let word = "hello"

        sut.addSearch(word)

        let searches = sut.getRecentSearches()
        XCTAssertEqual(searches.count, 1, "Should have one search")
        XCTAssertEqual(searches.first, word, "Should contain added word")
    }

    func testAddSearch_WithMultipleWords_ShouldAddInOrder() {

        let words = ["word1", "word2", "word3"]

        words.forEach { sut.addSearch($0) }

        let searches = sut.getRecentSearches()
        XCTAssertEqual(searches.count, 3, "Should have three searches")
        XCTAssertEqual(searches, words.reversed(), "Should be in reverse order (newest first)")
    }

    func testAddSearch_WithDuplicate_ShouldMoveToTop() {

        sut.addSearch("word1")
        sut.addSearch("word2")
        sut.addSearch("word3")

        sut.addSearch("word2")

        let searches = sut.getRecentSearches()
        XCTAssertEqual(searches.first, "word2", "Should move duplicate to top")
        XCTAssertEqual(searches.count, 3, "Should not add duplicate")
    }

    func testAddSearch_ShouldLimitToMaxCount() {

        let words = ["word1", "word2", "word3", "word4", "word5", "word6"]

        words.forEach { sut.addSearch($0) }

        let searches = sut.getRecentSearches()
        XCTAssertEqual(searches.count, 5, "Should limit to 5 searches")
        XCTAssertEqual(searches.first, "word6", "Should keep newest words")
    }

    func testAddSearch_ShouldTrimWhitespace() {

        let wordWithSpaces = "  hello  "
        let expectedWord = "hello"

        sut.addSearch(wordWithSpaces)

        let searches = sut.getRecentSearches()
        XCTAssertEqual(searches.first, expectedWord, "Should trim whitespace")
    }

    func testAddSearch_WithEmptyString_ShouldNotAdd() {

        sut.addSearch("word1")
        sut.addSearch("   ")

        let searches = sut.getRecentSearches()
        XCTAssertEqual(searches.count, 1, "Should not add empty string")
    }

    func testAddSearch_ShouldBeCaseInsensitiveForDuplicates() {

        sut.addSearch("Hello")
        sut.addSearch("HELLO")

        let searches = sut.getRecentSearches()
        XCTAssertEqual(searches.count, 1, "Should treat as duplicate (case-insensitive)")
        XCTAssertEqual(searches.first, "HELLO", "Should update with new case")
    }
}

