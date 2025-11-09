//
//  SearchPresenter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import Foundation

protocol SearchPresenterProtocol: AnyObject {
    var view: SearchViewControllerProtocol? { get set }
    var interactor: SearchInteractorInputProtocol? { get set }
    var router: SearchRouterProtocol? { get set }
    
    func viewDidLoad()
    func didTapSearchButton(word: String)
    func didTapRecentSearchCell(word: String)
}

final class SearchPresenter: SearchPresenterProtocol {
    
    weak var view: SearchViewControllerProtocol?
    var interactor: SearchInteractorInputProtocol?
    var router: SearchRouterProtocol?
    
    func viewDidLoad() {
        interactor?.fetchRecentSearches()
    }
    
    func didTapSearchButton(word: String) {
        
        let trimmedWord = word.trimmingCharacters(in: .whitespacesAndNewlines)
        
        interactor?.saveSearch(trimmedWord)
        router?.navigateToSearchDetail(with: trimmedWord)
        
    }
    
    func didTapRecentSearchCell(word: String) {
        
        let trimmedWord = word.trimmingCharacters(in: .whitespacesAndNewlines)
        
        router?.navigateToSearchDetail(with: trimmedWord)

    }
    
}

extension SearchPresenter: SearchInteractorOutputProtocol {
    
    func didFetchRecentSearches(_ searches: [String]) {
        view?.displayRecentSearches(searches)
    }
    
}
