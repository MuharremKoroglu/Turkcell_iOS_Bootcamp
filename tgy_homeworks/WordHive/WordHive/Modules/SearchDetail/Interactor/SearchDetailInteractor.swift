//
//  SearchDetailInteractor.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import Foundation
import NetworkKit

protocol SearchDetailInteractorInputProtocol: AnyObject {
    func fetchSearchDetailData(with word: String)
}

protocol SearchDetailInteractorOutputProtocol: AnyObject {
    
    func didFetchSearchDetailData(
        word: WordModel,
        synonyms: [ScoredWordModel],
        antonyms: [ScoredWordModel]
    )
    
    func didFetchSearcDetailData(with error: EmptyViewTypes)
    
}

final class SearchDetailInteractor: SearchDetailInteractorInputProtocol {
    
    weak var presenter: SearchDetailInteractorOutputProtocol?
    
    private let service: NetworkServiceProtocol
    
    init(service: NetworkServiceProtocol) {
        self.service = service
    }
    
    func fetchSearchDetailData(with word: String) {
        
        Task {
            
            do {
                
                async let wordTask = fetchSearchedWord(for: word)
                async let synonymsTask = fetchSearchedWordSynonyms(for: word)
                async let antonymsTask = fetchSearchedWordAntonyms(for: word)
                
                let (searchedWord, synonyms, antonyms) = try await (
                    wordTask,
                    synonymsTask,
                    antonymsTask
                )
                                
                await MainActor.run {
                    presenter?.didFetchSearchDetailData(
                        word: searchedWord,
                        synonyms: synonyms,
                        antonyms: antonyms
                    )
                }
                
            } catch {
                
                await MainActor.run {
                    presenter?.didFetchSearcDetailData(with: .loadingSearchWordFailed)
                }
                
            }

        }
        
    }
    
    
}

private extension SearchDetailInteractor {
    
    func fetchSearchedWord(for word: String) async throws -> WordModel {
        
        let words: [WordModel] = try await service.performRequest(
            request: RequestService.word(
                word: word
            )
        )
        
        guard let word = words.first else {
            throw InteratorErrorTypes.failedToFetchSearchedWord
        }
        
        return word
        
    }
    
    func fetchSearchedWordSynonyms(for word: String) async throws -> [ScoredWordModel] {
        
        let synonyms: [ScoredWordModel] = try await service.performRequest(
            request: RequestService.synonym(
                word: word
            )
        )
        
        return synonyms
        
    }
    
    func fetchSearchedWordAntonyms(for word: String) async throws -> [ScoredWordModel] {
        
        let antonyms: [ScoredWordModel] = try await service.performRequest(
            request: RequestService.antonyms(
                word: word
            )
        )
        
        return antonyms
        
    }
    
}
