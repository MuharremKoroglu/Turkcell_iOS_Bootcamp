//
//  SearchInteractorTests.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import XCTest
@testable import WordHive

final class SearchInteractorTests: XCTestCase {

    var sut: SearchInteractor!
    var mockService: MockRecentSearchesService!
    var mockPresenter: MockSearchInteractorOutput!

    override func setUp() {
        super.setUp()
        
        mockService = MockRecentSearchesService()
        mockPresenter = MockSearchInteractorOutput()
        
        sut = SearchInteractor(service: mockService)
        sut.presenter = mockPresenter
    }
    
    override func tearDown() {
        sut = nil
        mockService = nil
        mockPresenter = nil
        super.tearDown()
    }

    func testFetchRecentSearches_ShouldReturnSearches() {

        let expectedSearches = ["hello", "world", "test"]
        mockService.setSearches(expectedSearches)

        sut.fetchRecentSearches()

        XCTAssertEqual(mockService.getRecentSearchesCallCount, 1, "Should call service")
        XCTAssertEqual(mockPresenter.didFetchRecentSearchesCallCount, 1, "Should notify presenter")
        XCTAssertEqual(mockPresenter.lastSearches, expectedSearches, "Should return correct searches")
    }

    func testFetchRecentSearches_WithEmptyList_ShouldReturnEmptyArray() {

        mockService.setSearches([])

        sut.fetchRecentSearches()

        XCTAssertEqual(mockPresenter.lastSearches?.count, 0, "Should return empty array")
    }

    func testSaveSearch_ShouldAddSearchAndRefreshList() {

        let searchWord = "newsearch"
        mockService.setSearches([])
        
        sut.saveSearch(searchWord)

        XCTAssertEqual(mockService.addSearchCallCount, 1, "Should call service to add search")
        XCTAssertEqual(mockService.lastAddedSearch, searchWord, "Should add correct word")
        XCTAssertEqual(mockService.getRecentSearchesCallCount, 1, "Should refresh searches after adding")
        XCTAssertEqual(mockPresenter.didFetchRecentSearchesCallCount, 1, "Should notify presenter")
    }

    func testSaveSearch_WithExistingSearch_ShouldMoveToTop() {

        let existingSearches = ["word1", "word2", "word3"]
        mockService.setSearches(existingSearches)

        sut.saveSearch("word2")

        let updatedSearches = mockService.getRecentSearches()
        XCTAssertEqual(updatedSearches.first, "word2", "Should move existing word to top")
        XCTAssertEqual(updatedSearches.count, 3, "Should maintain count")
    }
}

final class MockSearchInteractorOutput: SearchInteractorOutputProtocol {
    
    var didFetchRecentSearchesCallCount = 0
    var lastSearches: [String]?
    
    func didFetchRecentSearches(_ searches: [String]) {
        didFetchRecentSearchesCallCount += 1
        lastSearches = searches
    }
}

