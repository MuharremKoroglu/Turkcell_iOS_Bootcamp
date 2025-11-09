//
//  HomeInteractorTests.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import XCTest
@testable import WordHive

final class HomeInteractorTests: XCTestCase {

    var sut: HomeInteractor!
    var mockNetworkService: MockNetworkService!
    var mockPresenter: MockHomeInteractorOutput!
    
    override func setUp() {
        super.setUp()
        
        mockNetworkService = MockNetworkService()
        mockPresenter = MockHomeInteractorOutput()
        
        sut = HomeInteractor(service: mockNetworkService)
        sut.presenter = mockPresenter
    }
    
    override func tearDown() {
        sut = nil
        mockNetworkService = nil
        mockPresenter = nil
        super.tearDown()
    }

    func testFetchHomeData_WithNetworkError_ShouldReturnError() async {

        mockNetworkService.shouldReturnError = true
        mockNetworkService.errorToReturn = NSError(domain: "TestError", code: -1, userInfo: nil)
        
        await sut.fetchHomeData()
        
        try? await Task.sleep(nanoseconds: 1_500_000_000)
        
        XCTAssertEqual(mockPresenter.didFetchHomeDataErrorCallCount, 1, "Should call error callback")
        XCTAssertEqual(mockPresenter.lastError, .loadingDataFailed, "Should return correct error type")
    }
    
    func testFetchHomeData_WithEmptyWordResponse_ShouldReturnError() async {

        mockNetworkService.returnEmptyArray = true

        await sut.fetchHomeData()

        try? await Task.sleep(nanoseconds: 1_500_000_000)

        XCTAssertEqual(mockPresenter.didFetchHomeDataErrorCallCount, 1, "Should call error callback")
        XCTAssertEqual(mockPresenter.lastError, .loadingDataFailed, "Should return correct error type")
    }

    func testFetchHomeData_ShouldCallNetworkService() async {

        mockNetworkService.shouldReturnError = true
        mockNetworkService.errorToReturn = NSError(domain: "TestError", code: -1, userInfo: nil)

        await sut.fetchHomeData()

        try? await Task.sleep(nanoseconds: 1_500_000_000)

        XCTAssertGreaterThan(mockNetworkService.performRequestCallCount, 0, "Should call network service")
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

final class MockHomeInteractorOutput: HomeInteractorOutputProtocol {
    
    var didFetchHomeDataSuccessCallCount = 0
    var didFetchHomeDataErrorCallCount = 0
    
    var lastTodaysWord: WordModel?
    var lastTrendingWords: [ScoredWordModel]?
    var lastConfusedWords: [ConfusedWordsModel]?
    var lastError: EmptyViewTypes?
    
    func didFetchHomeData(
        todaysWord: WordModel,
        trendingWords: [ScoredWordModel],
        confusedWords: [ConfusedWordsModel]
    ) {
        didFetchHomeDataSuccessCallCount += 1
        lastTodaysWord = todaysWord
        lastTrendingWords = trendingWords
        lastConfusedWords = confusedWords
    }
    
    func didFetchHomeData(error: EmptyViewTypes) {
        didFetchHomeDataErrorCallCount += 1
        lastError = error
    }
}

