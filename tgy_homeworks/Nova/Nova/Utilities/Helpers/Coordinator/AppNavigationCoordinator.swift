//
//  AppNavigationCoordinator.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 7.10.2025.
//

import UIKit
import OnboardingKit
import NetworkKit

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
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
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
            backgroundStyle: .image(UIImage(resource: .background)),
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
        
        let networkService = NetworkService()
        let viewModel = HomeViewModel(networkService: networkService)
        
        let layoutManager = CompositionalLayoutManager()
        let layoutProvider = HomeLayoutProvider(layoutManager: layoutManager)
        
        let homeNavigationController = UINavigationController(
            rootViewController: HomeViewController(
                coordinator: self,
                networkService: networkService,
                viewModel: viewModel,
                layoutProvider: layoutProvider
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
