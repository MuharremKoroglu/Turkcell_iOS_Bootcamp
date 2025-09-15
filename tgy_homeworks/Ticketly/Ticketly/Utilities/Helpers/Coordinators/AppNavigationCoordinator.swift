//
//  AppNavigationCoordinator.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import UIKit

final class AppNavigationCoordinator {
    
    private let window: UIWindow
    private let userDefaults: UserDefaults
    private var navigationController: UINavigationController?
    
    init(window: UIWindow, userDefaults: UserDefaults = .standard) {
        self.window = window
        self.userDefaults = userDefaults
    }
    
    func start() {
        showLaunchScreen()
    }
    
    func push(_ viewController: UIViewController) {
        navigationController?.pushViewController(viewController, animated: true)
    }
    
    func popToRoot() {
        navigationController?.popToRootViewController(animated: true)
    }
    
}

extension AppNavigationCoordinator: OnboardingViewControllerDelegate {
    
    func onboardingDidFinish(_ controller: OnboardingViewController) {
        
        userDefaults.set(true, forKey: "hasSeenOnboarding")
        showMainApp()
        
    }
    
}

private extension AppNavigationCoordinator {
    
    func showLaunchScreen() {
        
        let launchVC = LaunchViewController()
        
        window.rootViewController = launchVC
        window.overrideUserInterfaceStyle = .light
        window.makeKeyAndVisible()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) { [weak self] in
            self?.decideInitialFlow()
        }
        
    }
    
    func decideInitialFlow() {
        
        let hasSeenOnboarding = userDefaults.bool(forKey: "hasSeenOnboarding")
        
        if hasSeenOnboarding {
            showMainApp()
        } else {
            showOnboarding()
        }
        
    }
    
    func showOnboarding() {
        
        let onboardingVC = OnboardingViewController()
        onboardingVC.delegate = self
        setRootViewController(onboardingVC)
        
    }
    
    func showMainApp() {
        
        
        let viewModel = MainSharedViewModel()
        
        let homeNavigationController = UINavigationController(
            rootViewController: HomeViewController(
                coordinator: self,
                viewModel: viewModel
            )
        )
        
        navigationController = homeNavigationController
        
        setRootViewController(homeNavigationController)
        
    }
    
    func setRootViewController(_ vc: UIViewController) {
        
        UIView.transition(
            with: window,
            duration: 0.5,
            options: .transitionCrossDissolve,
            animations: {
                self.window.rootViewController = vc
            }
        )
        
    }
    
}
