//
//  HomeInteractor.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 3.11.2025.
//

import Foundation
import NetworkKit

protocol HomeInteractorInputProtocol: AnyObject {
    func fetchHomeData()
}

protocol HomeInteractorOutputProtocol: AnyObject {
    
    func didFetchHomeData(
        todaysWord: WordModel,
        trendingWords: [ScoredWordModel],
        confusedWords: [ConfusedWordsModel]
    )
    
    func didFetchHomeData(
        error: EmptyViewTypes
    )
    
}

final class HomeInteractor: HomeInteractorInputProtocol {

    weak var presenter: HomeInteractorOutputProtocol?
    
    private let service: NetworkServiceProtocol
    
    init(service: NetworkServiceProtocol) {
        self.service = service
    }
    
    func fetchHomeData() {
        
        Task {
            
            do {
                
                async let todaysWordTask = fetchTodaysWord()
                
                async let trendingWordsTask = fetchTrendingWords()
                
                async let confusedWordsTask = fetchConfusedWords()
                
                let (todaysWord, trendingWords, confusedWords) = try await (
                    todaysWordTask,
                    trendingWordsTask,
                    confusedWordsTask
                )
                
                await MainActor.run {
                    presenter?.didFetchHomeData(
                        todaysWord: todaysWord,
                        trendingWords: trendingWords,
                        confusedWords: confusedWords
                    )
                }
                
            } catch {
                
                await MainActor.run {
                    presenter?.didFetchHomeData(error: .loadingDataFailed)
                }
                
            }
            
        }

    }

}

private extension HomeInteractor {
    
    func fetchTodaysWord() async throws -> WordModel {
        
        let words: [WordModel] = try await service.performRequest(
            request: RequestService.word(word: Constants.randomWord)
        )
        
        guard let todaysWord = words.first else {
            throw InteratorErrorTypes.failedToFetchTodaysWord
        }
                
        return todaysWord
        
    }
    
    func fetchTrendingWords() async throws -> [ScoredWordModel] {
        
        let trendingWords: [ScoredWordModel] = try await service.performRequest(
            request: RequestService.trends(word: Constants.randomWord)
        )
                
        return trendingWords

    }
    
    func fetchConfusedWords() async throws -> [ConfusedWordsModel] {
                
        async let firstConfusedWordsTask = fetchConfusedWord(for: Constants.homophoneSourceWords[0])
        async let secondConfusedWordsTask = fetchConfusedWord(for: Constants.homophoneSourceWords[1])
        async let thirdConfusedWordsTask = fetchConfusedWord(for: Constants.homophoneSourceWords[2])
        
        let (firstConfusedWords, secondConfusedWords, thirdConfusedWords) = try await (
            firstConfusedWordsTask,
            secondConfusedWordsTask,
            thirdConfusedWordsTask
        )
        
        let confusedWords = [
            firstConfusedWords,
            secondConfusedWords,
            thirdConfusedWords
        ]
                
        return confusedWords
        
    }
    
    func fetchConfusedWord(for word: String) async throws -> ConfusedWordsModel {
                
        let homophones: [ScoredWordModel] = try await service.performRequest(
            request: RequestService.homophone(word: word)
        )
        
        guard let homophoneModel = homophones.first,
              let homophoneWord = homophoneModel.word else {
            throw InteratorErrorTypes.noHomophoneFound(word: word)
        }
                
        async let wordADefinitionTask: [WordModel] = service.performRequest(
            request: RequestService.word(word: word)
        )
        
        async let wordBDefinitonTask: [WordModel] = service.performRequest(
            request: RequestService.word(word: homophoneWord)
        )
        
        let (wordADefinitions, wordBDefinitions) = try await (wordADefinitionTask, wordBDefinitonTask)
        
        guard let wordA = wordADefinitions.first,
              let wordB = wordBDefinitions.first else {
            throw InteratorErrorTypes.noDefinitionFound(word: "\(word) or \(homophoneWord)")
        }
                
        let confusedWord = ConfusedWordsModel(wordA: wordA, wordB: wordB)
        
        return confusedWord
        
    }
    
}

