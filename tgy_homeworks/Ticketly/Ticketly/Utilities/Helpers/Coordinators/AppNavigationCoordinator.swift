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
    
    init(window: UIWindow, userDefaults: UserDefaults = .standard) {
        self.window = window
        self.userDefaults = userDefaults
    }
    
    func start() {
        showLaunchScreen()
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
        window.makeKeyAndVisible()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [weak self] in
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
        
        let mainVC = MainTabBarController()
        setRootViewController(mainVC)
        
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
