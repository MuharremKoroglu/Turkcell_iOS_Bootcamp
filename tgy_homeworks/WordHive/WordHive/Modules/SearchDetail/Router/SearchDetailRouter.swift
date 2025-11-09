//
//  SearchDetailRouter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import UIKit

protocol SearchDetailRouterProtocol: AnyObject {
    static func createSearchModule(with word: String) -> UIViewController
}

final class SearchDetailRouter: SearchDetailRouterProtocol {
    
    weak var view: UIViewController?
    
    static func createSearchModule(with word: String) -> UIViewController {
        
        let view = SearchDetailViewController()
        
        let audioService = DependencyContainerManager.audioService
        
        let presenter = SearchDetailPresenter(
            initialWord: word,
            audioService: audioService
        )
        
        let service = DependencyContainerManager.networkService
        let interactor = SearchDetailInteractor(service: service)
        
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
