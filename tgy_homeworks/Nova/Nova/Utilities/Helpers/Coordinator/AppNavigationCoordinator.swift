//
//  AppNavigationCoordinator.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 7.10.2025.
//

import UIKit
import OnboardingKit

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

extension AppNavigationCoordinator: OnboardingKit.OnboardingContainerViewControllerDelegate {
    
    func onboardingDidSkip(_ controller: OnboardingKit.OnboardingContainerViewController) {
        
        userDefaults.set(true, forKey: "hasSeenOnboarding")
        showMainApp()
        
    }
    
    
    func onboardingDidFinish(_ controller: OnboardingKit.OnboardingContainerViewController) {
        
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
        
        let pages: [OnboardingPageModel] = OnboardingType.allCases.map({
            OnboardingPageModel(
                image: $0.imageName,
                title: $0.title,
                description: $0.description
            )
        })
        
        let theme: OnboardingThemeModel = OnboardingThemeModel(
            backgroundStyle: .gradient(
                colors: [UIColor.deepSpaceBlue,UIColor.cosmicBlue],
                startPoint: CGPoint(x: 0, y: 0),
                endPoint: CGPoint(x: 1, y: 1)
            ),
            titleColor: .white,
            descriptionColor: .systemGray,
            currentPageIndicatorTintColor: .starGlow,
            continueButtonBackgroundColor: .deepSpaceBlue,
            skipButtonTitleColor: .white
            
        )
        
        let onboardingVC = OnboardingContainerViewController(
            pages: pages,
            theme: theme
        )
        
        onboardingVC.delegate = self
        setRootViewController(onboardingVC)
        
    }
    
    func showMainApp() {
        
                
        let homeNavigationController = UINavigationController(
            rootViewController: HomeViewController(
                coordinator: self,
            )
        )
        
        homeNavigationController.setNavigationBarHidden(true, animated: false)
        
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
