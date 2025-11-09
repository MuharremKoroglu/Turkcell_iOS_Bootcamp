//
//  LaunchRouter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 9.11.2025.
//

import UIKit

protocol LaunchRouterProtocol: AnyObject {
    static func createLaunchModule() -> UIViewController
    func navigateToNextScreen()
}

final class LaunchRouter: LaunchRouterProtocol {
    
    weak var viewController: UIViewController?
    
    static func createLaunchModule() -> UIViewController {
        let view = LaunchViewController()
        let presenter = LaunchPresenter()
        let router = LaunchRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        router.viewController = view
        
        return view
    }
    
    func navigateToNextScreen() {
        let homeModule = HomeRouter.createHomeModule()
        let navigationController = UINavigationController(rootViewController: homeModule)
        navigationController.navigationBar.prefersLargeTitles = false
        
        if let windowScene = viewController?.view.window?.windowScene {
            if let window = windowScene.windows.first {
                window.rootViewController = navigationController
                window.makeKeyAndVisible()
            }
        }
    }

}
