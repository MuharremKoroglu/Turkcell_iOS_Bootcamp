//
//  SearchDetailRouter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import UIKit

protocol SearchDetailRouterProtocol: AnyObject {
    static func createSearchModule() -> UIViewController
}

final class SearchDetailRouter: SearchDetailRouterProtocol {
    
    weak var view: UIViewController?
    
    static func createSearchModule() -> UIViewController {
        
        let view = SearchDetailViewController()
        let presenter = SearchDetailPresenter()
        let interactor = SearchDetailInteractor()
        let router = SearchDetailRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.view = view
        
        return view
        
    }
    
}
