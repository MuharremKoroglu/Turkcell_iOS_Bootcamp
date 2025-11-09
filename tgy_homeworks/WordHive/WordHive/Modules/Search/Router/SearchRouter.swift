//
//  SearchRouter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

protocol SearchRouterProtocol: AnyObject {
    static func createSearchModule() -> UIViewController
    func navigateToSearchDetail(with word: String)
}
    
final class SearchRouter: SearchRouterProtocol {
    
    weak var view: UIViewController?
    
    static func createSearchModule() -> UIViewController {
        
        let view = SearchViewController()
        let presenter = SearchPresenter()
        
        let service = DependencyContainerManager.recentSearchesService
        let interactor = SearchInteractor(service: service)
        
        let router = SearchRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.view = view
        
        return view
        
    }
    
    func navigateToSearchDetail(with word: String) {
        let searchDetailModule = SearchDetailRouter.createSearchModule(with: word)
        view?.navigationController?.pushViewController(searchDetailModule, animated: true)
    }
    
}
