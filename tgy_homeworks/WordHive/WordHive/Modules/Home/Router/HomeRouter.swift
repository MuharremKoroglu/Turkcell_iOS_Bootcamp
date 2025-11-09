//
//  HomeRouter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 3.11.2025.
//

import UIKit

enum Routes {
    
    case search
    case searchDetail(word: String)
    
}

protocol HomeRouterProtocol {
    static func createHomeModule() -> UIViewController
    func navigate(to destination: Routes)
}

final class HomeRouter: HomeRouterProtocol {
    
    weak var view: UIViewController?
        
    static func createHomeModule() -> UIViewController {
        
        let view = HomeViewController()
        
        let audioService = DependencyContainerManager.audioService
        let presenter = HomePresenter(audioService: audioService)
        
        let networkService = DependencyContainerManager.networkService
        let interactor = HomeInteractor(service: networkService)
        
        let router = HomeRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.view = view
        
        return view
    }
    
    func navigate(to destination: Routes) {
        switch destination {
        case .search:
            let searchModule = SearchRouter.createSearchModule()
            view?.navigationController?.pushViewController(searchModule, animated: true)
        case .searchDetail(let word):
            let searchDetailModule = SearchDetailRouter.createSearchModule(with: word)
            view?.navigationController?.pushViewController(searchDetailModule, animated: true)
        }
    }
    
}
