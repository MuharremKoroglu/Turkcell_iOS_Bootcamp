//
//  SearchRouter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

protocol SearchRouterProtocol: AnyObject {
    static func createSearchModule() -> UIViewController
}
    
final class SearchRouter: SearchRouterProtocol {
    
    weak var view: UIViewController?
    
    static func createSearchModule() -> UIViewController {
        
        let view = SearchViewController()
        let presenter = SearchPresenter()
        let interactor = SearchInteractor()
        let router = SearchRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.view = view
        
        return view
        
    }
    
}
