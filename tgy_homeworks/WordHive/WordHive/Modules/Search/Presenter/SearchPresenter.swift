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
    
    
}

final class SearchPresenter: SearchPresenterProtocol {
    
    weak var view: SearchViewControllerProtocol?
    var interactor: SearchInteractorInputProtocol?
    var router: SearchRouterProtocol?
    
}

extension SearchPresenter: SearchInteractorOutputProtocol {
    
    
    
}
