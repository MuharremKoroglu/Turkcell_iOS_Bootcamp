//
//  SearchInteractor.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import Foundation

protocol SearchInteractorInputProtocol: AnyObject {
    func fetchRecentSearches()
    func saveSearch(_ word: String)
}

protocol SearchInteractorOutputProtocol: AnyObject {
    func didFetchRecentSearches(_ searches: [String])
}

final class SearchInteractor: SearchInteractorInputProtocol {
    
    weak var presenter: SearchInteractorOutputProtocol?
    
    private let service: RecentSearchesServiceProtocol
    
    init(service: RecentSearchesServiceProtocol) {
        self.service = service
    }
    
    func fetchRecentSearches() {
        let searches = service.getRecentSearches()
        presenter?.didFetchRecentSearches(searches)
    }
    
    func saveSearch(_ word: String) {
        service.addSearch(word)
        fetchRecentSearches()
    }
    
}
