//
//  HomePresenterTests.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import XCTest
@testable import WordHive

final class HomePresenterTests: XCTestCase {

    var sut: HomePresenter!
    var mockView: MockHomeViewController!
    var mockInteractor: MockHomeInteractor!
    var mockRouter: MockHomeRouter!
    var mockAudioService: MockAudioService!

    override func setUp() {
        super.setUp()
        
        mockView = MockHomeViewController()
        mockInteractor = MockHomeInteractor()
        mockRouter = MockHomeRouter()
        mockAudioService = MockAudioService()
        
        sut = HomePresenter(audioService: mockAudioService)
        sut.view = mockView
        sut.interactor = mockInteractor
        sut.router = mockRouter
    }
    
    override func tearDown() {
        sut = nil
        mockView = nil
        mockInteractor = nil
        mockRouter = nil
        mockAudioService = nil
        super.tearDown()
    }

    func testViewDidLoad_ShouldShowLoadingAndFetchData() {

        sut.viewDidLoad()

        XCTAssertEqual(mockView.showLoadingCallCount, 1, "Should show loading indicator")
        XCTAssertEqual(mockInteractor.fetchHomeDataCallCount, 1, "Should request data from interactor")
    }

    func testDidTapSearchPlaceholderButton_ShouldNavigateToSearch() {

        sut.didTapSearchPlaceholderButton()
        
        XCTAssertEqual(mockRouter.navigateCallCount, 1, "Should call router navigate")
        if case .search = mockRouter.lastNavigationDestination {

        } else {
            XCTFail("Should navigate to search screen")
        }
    }

    func testDidTapTodaysWordSection_ShouldNavigateToSearchDetail() {

        let testWord = "hello"

        sut.didTapTodaysWordSection(word: testWord)

        XCTAssertEqual(mockRouter.navigateCallCount, 1, "Should call router navigate")
        if case .searchDetail(let word) = mockRouter.lastNavigationDestination {
            XCTAssertEqual(word, testWord, "Should navigate with correct word")
        } else {
            XCTFail("Should navigate to searchDetail destination")
        }
    }

    func testDidTapAudioButton_WithValidURL_ShouldPlayAudio() {

        let testURL = "https://example.com/audio.mp3"

        sut.didTapAudioButton(urlString: testURL)

        XCTAssertEqual(mockAudioService.playAudioCallCount, 1, "Should call audio service")
        XCTAssertEqual(mockAudioService.lastPlayedURL, testURL, "Should play correct audio URL")
    }

    func testDidTapAudioButton_WithNilURL_ShouldNotCrash() {

        sut.didTapAudioButton(urlString: nil)

        XCTAssertEqual(mockAudioService.playAudioCallCount, 1, "Should still call audio service")
        XCTAssertNil(mockAudioService.lastPlayedURL, "URL should be nil")
    }

    func testDidFetchHomeData_ShouldHideLoadingAndDisplayData() {

        let todaysWord = createMockWordModel(word: "test")
        let trendingWords = [createMockScoredWordModel(word: "trending", score: 100)]
        let confusedWords = [createMockConfusedWordsModel()]

        sut.didFetchHomeData(
            todaysWord: todaysWord,
            trendingWords: trendingWords,
            confusedWords: confusedWords
        )

        XCTAssertEqual(mockView.hideLoadingCallCount, 1, "Should hide loading indicator")
        XCTAssertEqual(mockView.displayDataCallCount, 1, "Should display data")
        XCTAssertEqual(mockView.displayedTodaysWord?.word, "test", "Should display correct today's word")
        XCTAssertEqual(mockView.displayedTrendingWords?.count, 1, "Should display trending words")
        XCTAssertEqual(mockView.displayedConfusedWords?.count, 1, "Should display confused words")
    }

    func testDidFetchHomeData_WithError_ShouldHideLoadingAndDisplayError() {

        let error = EmptyViewTypes.loadingDataFailed

        sut.didFetchHomeData(error: error)

        XCTAssertEqual(mockView.hideLoadingCallCount, 1, "Should hide loading indicator")
        XCTAssertEqual(mockView.displayErrorCallCount, 1, "Should display error")
        XCTAssertEqual(mockView.displayedError, error, "Should display correct error")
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
    
    private func createMockConfusedWordsModel() -> ConfusedWordsModel {
        let wordA = createMockWordModel(word: "wordA")
        let wordB = createMockWordModel(word: "wordB")
        return ConfusedWordsModel(wordA: wordA, wordB: wordB)
    }
}

final class MockHomeInteractor: HomeInteractorInputProtocol {
    
    var fetchHomeDataCallCount = 0
    
    func fetchHomeData() {
        fetchHomeDataCallCount += 1
    }
}

