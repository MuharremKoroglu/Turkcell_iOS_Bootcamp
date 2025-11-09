//
//  MockNetworkService.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import Foundation
import NetworkKit
@testable import WordHive

final class MockNetworkService: NetworkServiceProtocol {

    nonisolated(unsafe) var shouldReturnError = false
    nonisolated(unsafe) var errorToReturn: Error?
    nonisolated(unsafe) var returnEmptyArray = false

    nonisolated(unsafe) var wordResponse: [WordModel]?
    nonisolated(unsafe) var trendingWordsResponse: [ScoredWordModel]?
    nonisolated(unsafe) var confusedWordsResponse: [ScoredWordModel]?
    nonisolated(unsafe) var synonymsResponse: [ScoredWordModel]?
    nonisolated(unsafe) var antonymsResponse: [ScoredWordModel]?

    nonisolated(unsafe) var performRequestCallCount = 0
    nonisolated(unsafe) var lastRequest: Request?

    func performRequest<T: Decodable>(request: any Request) async throws -> T {
        performRequestCallCount += 1
        lastRequest = request
        
        if shouldReturnError {
            throw errorToReturn ?? NSError(domain: "MockNetworkService", code: -1, userInfo: [NSLocalizedDescriptionKey: "Mock network error"])
        }
        
        if returnEmptyArray {
            return [] as! T
        }

        if let wordRequest = request as? RequestService {
            switch wordRequest {
            case .word:
                if let response = wordResponse {
                    return response as! T
                }
            case .trends:
                if let response = trendingWordsResponse {
                    return response as! T
                }
            case .homophone:
                if let response = confusedWordsResponse {
                    return response as! T
                }
            case .synonym:
                if let response = synonymsResponse {
                    return response as! T
                }
            case .antonyms:
                if let response = antonymsResponse {
                    return response as! T
                }
            }
        }

        return [] as! T
    }

    func reset() {
        shouldReturnError = false
        errorToReturn = nil
        returnEmptyArray = false
        wordResponse = nil
        trendingWordsResponse = nil
        confusedWordsResponse = nil
        synonymsResponse = nil
        antonymsResponse = nil
        performRequestCallCount = 0
        lastRequest = nil
    }
    
}

