//
//  SearchDetailInteractorTests.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import XCTest
@testable import WordHive

final class SearchDetailInteractorTests: XCTestCase {

    var sut: SearchDetailInteractor!
    var mockNetworkService: MockNetworkService!
    var mockPresenter: MockSearchDetailInteractorOutput!

    override func setUp() {
        super.setUp()

        mockNetworkService = MockNetworkService()
        mockPresenter = MockSearchDetailInteractorOutput()
        
        sut = SearchDetailInteractor(service: mockNetworkService)
        sut.presenter = mockPresenter
    }
    
    override func tearDown() {

        mockPresenter?.successExpectation = nil
        mockPresenter?.errorExpectation = nil
        sut = nil
        mockNetworkService = nil
        mockPresenter = nil
        super.tearDown()
    }

    func testFetchSearchDetailData_WithSuccessfulResponses_ShouldReturnData() {

        let expectation = expectation(description: "Fetch search detail data")
        let word = createMockWordModel(word: "hello")
        let synonyms = [
            createMockScoredWordModel(word: "synonym1", score: 100),
            createMockScoredWordModel(word: "synonym2", score: 90)
        ]
        let antonyms = [
            createMockScoredWordModel(word: "antonym1", score: 80),
            createMockScoredWordModel(word: "antonym2", score: 70)
        ]
        
        mockNetworkService.wordResponse = [word]
        mockNetworkService.synonymsResponse = synonyms
        mockNetworkService.antonymsResponse = antonyms

        mockPresenter.successExpectation = expectation

        let initialCallCount = mockPresenter.didFetchSearchDetailDataSuccessCallCount

        sut.fetchSearchDetailData(with: "hello")

        wait(for: [expectation], timeout: 3.0)

        XCTAssertEqual(mockPresenter.didFetchSearchDetailDataSuccessCallCount, initialCallCount + 1, "Should call success callback")
        XCTAssertNotNil(mockPresenter.lastWord, "Should have word data")
        XCTAssertNotNil(mockPresenter.lastSynonyms, "Should have synonyms")
        XCTAssertNotNil(mockPresenter.lastAntonyms, "Should have antonyms")
        XCTAssertEqual(mockPresenter.lastWord?.word, "hello", "Should return correct word")
        XCTAssertEqual(mockPresenter.lastSynonyms?.count, 2, "Should return correct synonyms count")
        XCTAssertEqual(mockPresenter.lastAntonyms?.count, 2, "Should return correct antonyms count")
    }

    func testFetchSearchDetailData_WithNetworkError_ShouldReturnError() {

        let expectation = expectation(description: "Fetch search detail data with error")
        mockNetworkService.shouldReturnError = true
        mockNetworkService.errorToReturn = NSError(domain: "TestError", code: -1, userInfo: nil)

        mockPresenter.errorExpectation = expectation
        
        let initialErrorCallCount = mockPresenter.didFetchSearchDetailDataErrorCallCount

        sut.fetchSearchDetailData(with: "hello")

        wait(for: [expectation], timeout: 3.0)

        XCTAssertEqual(mockPresenter.didFetchSearchDetailDataErrorCallCount, initialErrorCallCount + 1, "Should call error callback")
        XCTAssertEqual(mockPresenter.lastError, .loadingSearchWordFailed, "Should return correct error type")
    }

    func testFetchSearchDetailData_WithEmptyWordResponse_ShouldReturnError() {

        let expectation = expectation(description: "Fetch search detail data with empty response")
        mockNetworkService.returnEmptyArray = true

        mockPresenter.errorExpectation = expectation
        
        let initialErrorCallCount = mockPresenter.didFetchSearchDetailDataErrorCallCount

        sut.fetchSearchDetailData(with: "nonexistent")

        wait(for: [expectation], timeout: 3.0)

        XCTAssertEqual(mockPresenter.didFetchSearchDetailDataErrorCallCount, initialErrorCallCount + 1, "Should call error callback")
        XCTAssertEqual(mockPresenter.lastError, .loadingSearchWordFailed, "Should return correct error type")
    }

    func testFetchSearchDetailData_WithEmptySynonyms_ShouldReturnEmptyArray() {

        let expectation = expectation(description: "Fetch search detail data with empty synonyms")
        let word = createMockWordModel(word: "hello")
        mockNetworkService.wordResponse = [word]
        mockNetworkService.synonymsResponse = []
        mockNetworkService.antonymsResponse = []

        mockPresenter.successExpectation = expectation
        
        let initialCallCount = mockPresenter.didFetchSearchDetailDataSuccessCallCount

        sut.fetchSearchDetailData(with: "hello")

        wait(for: [expectation], timeout: 3.0)

        XCTAssertEqual(mockPresenter.didFetchSearchDetailDataSuccessCallCount, initialCallCount + 1, "Should call success callback")
        XCTAssertEqual(mockPresenter.lastSynonyms?.count, 0, "Should return empty synonyms array")
        XCTAssertEqual(mockPresenter.lastAntonyms?.count, 0, "Should return empty antonyms array")
    }

    private func createMockWordModel(word: String) -> WordModel {
        return WordModel(
            word: word,
            phonetics: [],
            meanings: []
        )
    }
    
    private func createMockScoredWordModel(word: String, score: Int) -> ScoredWordModel {
        return ScoredWordModel(word: word, score: score)
    }
}

final class MockSearchDetailInteractorOutput: SearchDetailInteractorOutputProtocol {
    
    var didFetchSearchDetailDataSuccessCallCount = 0
    var didFetchSearchDetailDataErrorCallCount = 0
    
    var lastWord: WordModel?
    var lastSynonyms: [ScoredWordModel]?
    var lastAntonyms: [ScoredWordModel]?
    var lastError: EmptyViewTypes?

    var successExpectation: XCTestExpectation?
    var errorExpectation: XCTestExpectation?
    
    func didFetchSearchDetailData(
        word: WordModel,
        synonyms: [ScoredWordModel],
        antonyms: [ScoredWordModel]
    ) {
        didFetchSearchDetailDataSuccessCallCount += 1
        lastWord = word
        lastSynonyms = synonyms
        lastAntonyms = antonyms
        successExpectation?.fulfill()
    }
    
    func didFetchSearcDetailData(with error: EmptyViewTypes) {
        didFetchSearchDetailDataErrorCallCount += 1
        lastError = error
        errorExpectation?.fulfill()
    }
}

