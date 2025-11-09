//
//  SearchPresenterTests.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import XCTest
@testable import WordHive

final class SearchPresenterTests: XCTestCase {

    var sut: SearchPresenter!
    var mockView: MockSearchViewController!
    var mockInteractor: MockSearchInteractorInput!
    var mockRouter: MockSearchRouter!

    override func setUp() {
        super.setUp()
        
        mockView = MockSearchViewController()
        mockInteractor = MockSearchInteractorInput()
        mockRouter = MockSearchRouter()
        
        sut = SearchPresenter()
        sut.view = mockView
        sut.interactor = mockInteractor
        sut.router = mockRouter
    }
    
    override func tearDown() {
        sut = nil
        mockView = nil
        mockInteractor = nil
        mockRouter = nil
        super.tearDown()
    }
    
    func testViewDidLoad_ShouldFetchRecentSearches() {

        sut.viewDidLoad()

        XCTAssertEqual(mockInteractor.fetchRecentSearchesCallCount, 1, "Should request recent searches")
    }

    func testDidTapSearchButton_WithValidWord_ShouldSaveAndNavigate() {

        let searchWord = "hello"

        sut.didTapSearchButton(word: searchWord)

        XCTAssertEqual(mockInteractor.saveSearchCallCount, 1, "Should save search")
        XCTAssertEqual(mockInteractor.lastSavedWord, searchWord, "Should save correct word")
        XCTAssertEqual(mockRouter.navigateToSearchDetailCallCount, 1, "Should navigate to detail")
        XCTAssertEqual(mockRouter.lastNavigatedWord, searchWord, "Should navigate with correct word")
    }

    func testDidTapSearchButton_ShouldTrimWhitespace() {

        let searchWord = "  hello  "
        let expectedWord = "hello"

        sut.didTapSearchButton(word: searchWord)

        XCTAssertEqual(mockInteractor.lastSavedWord, expectedWord, "Should trim whitespace")
        XCTAssertEqual(mockRouter.lastNavigatedWord, expectedWord, "Should navigate with trimmed word")
    }

    func testDidTapRecentSearchCell_ShouldNavigateToSearchDetail() {

        let searchWord = "world"

        sut.didTapRecentSearchCell(word: searchWord)

        XCTAssertEqual(mockRouter.navigateToSearchDetailCallCount, 1, "Should navigate to detail")
        XCTAssertEqual(mockRouter.lastNavigatedWord, searchWord, "Should navigate with correct word")
    }

    func testDidTapRecentSearchCell_ShouldTrimWhitespace() {

        let searchWord = "  test  "
        let expectedWord = "test"

        sut.didTapRecentSearchCell(word: searchWord)

        XCTAssertEqual(mockRouter.lastNavigatedWord, expectedWord, "Should trim whitespace")
    }

    func testDidFetchRecentSearches_ShouldDisplayInView() {

        let searches = ["word1", "word2", "word3"]

        sut.didFetchRecentSearches(searches)

        XCTAssertEqual(mockView.displayRecentSearchesCallCount, 1, "Should display searches")
        XCTAssertEqual(mockView.displayedRecentSearches, searches, "Should display correct searches")
    }
}

final class MockSearchInteractorInput: SearchInteractorInputProtocol {
    
    var fetchRecentSearchesCallCount = 0
    var saveSearchCallCount = 0
    var lastSavedWord: String?
    
    func fetchRecentSearches() {
        fetchRecentSearchesCallCount += 1
    }
    
    func saveSearch(_ word: String) {
        saveSearchCallCount += 1
        lastSavedWord = word
    }
}

