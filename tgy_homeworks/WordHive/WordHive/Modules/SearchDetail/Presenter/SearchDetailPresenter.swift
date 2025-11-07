//
//  SearchDetailPresenter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import Foundation

protocol SearchDetailPresenterProtocol: AnyObject {
    var view: SearchDetailViewControllerProtocol? { get set }
    var interactor: SearchDetailInteractorInputProtocol? { get set }
    var router: SearchDetailRouterProtocol? { get set }
    
}

final class SearchDetailPresenter: SearchDetailPresenterProtocol {
    
    weak var view: SearchDetailViewControllerProtocol?
    var interactor: SearchDetailInteractorInputProtocol?
    var router: SearchDetailRouterProtocol?
    
}

extension SearchDetailPresenter: SearchDetailInteractorOutputProtocol {
    
    
    
}
