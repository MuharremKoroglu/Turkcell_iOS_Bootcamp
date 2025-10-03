//
//  HomeRouter.swift
//  VIPERMovie
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import UIKit
import VIPERMovieAPI

protocol HomeRouterProtocol {
    func navigateToDetail(with movie: Movie)
}

final class HomeRouter {
    
    weak var navigationController: UINavigationController?
    private weak var homeVC: UIViewController?
    
    init(navigationController: UINavigationController? = nil) {
        self.navigationController = navigationController
    }
    
    static func createModule() -> UIViewController? {
        let view = HomeViewController()
        let interactor = HomeInteractor()
        let router = HomeRouter()
        let presenter = HomePresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.output = presenter
        router.navigationController = view.navigationController
        router.homeVC = view
        return view
        
    }
    
}

extension HomeRouter: HomeRouterProtocol {
    
    func navigateToDetail(with movie: Movie) {
        let detailVC = DetailRouter.createModule(with: movie)
        if let nav = navigationController ?? homeVC?.navigationController {
            nav.pushViewController(detailVC, animated: true)
        } else if let from = homeVC {
            from.present(UINavigationController(rootViewController: detailVC), animated: true)
        }
    }
    
}
