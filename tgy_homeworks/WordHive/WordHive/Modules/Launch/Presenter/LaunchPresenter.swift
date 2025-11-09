//
//  LaunchPresenter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 9.11.2025.
//

import Foundation

protocol LaunchPresenterProtocol: AnyObject {
    var view: LaunchViewControllerProtocol? { get set }
    var router: LaunchRouterProtocol? { get set }
    
    func viewDidLoad()
    func navigateToNextScreen()
}

final class LaunchPresenter: LaunchPresenterProtocol {
    
    weak var view: LaunchViewControllerProtocol?
    var router: LaunchRouterProtocol?
    
    func viewDidLoad() {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            
            guard let self else { return }
            
            self.view?.navigateToNextScreen()
            
        }
        
    }
    
    func navigateToNextScreen() {
        router?.navigateToNextScreen()
    }
    
}
