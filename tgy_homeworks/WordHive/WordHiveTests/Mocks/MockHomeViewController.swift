//
//  MockHomeViewController.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import Foundation
@testable import WordHive

final class MockHomeViewController: HomeViewControllerProtocol {

    var displayDataCallCount = 0
    var displayErrorCallCount = 0
    var showLoadingCallCount = 0
    var hideLoadingCallCount = 0
    
    var displayedTodaysWord: WordModel?
    var displayedTrendingWords: [ScoredWordModel]?
    var displayedConfusedWords: [ConfusedWordsModel]?
    var displayedError: EmptyViewTypes?

    func displayData(
        todaysWord: WordModel,
        trendingWords: [ScoredWordModel],
        confusedWords: [ConfusedWordsModel]
    ) {
        displayDataCallCount += 1
        displayedTodaysWord = todaysWord
        displayedTrendingWords = trendingWords
        displayedConfusedWords = confusedWords
    }
    
    func displayError(with error: EmptyViewTypes) {
        displayErrorCallCount += 1
        displayedError = error
    }
    
    func showLoading() {
        showLoadingCallCount += 1
    }
    
    func hideLoading() {
        hideLoadingCallCount += 1
    }

    func reset() {
        displayDataCallCount = 0
        displayErrorCallCount = 0
        showLoadingCallCount = 0
        hideLoadingCallCount = 0
        displayedTodaysWord = nil
        displayedTrendingWords = nil
        displayedConfusedWords = nil
        displayedError = nil
    }
}

