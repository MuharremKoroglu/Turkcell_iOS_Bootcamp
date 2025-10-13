//
//  ViewController.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 6.10.2025.
//

import UIKit
import NetworkKit

final class HomeViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let networkService: NetworkServiceProtocol
    private let viewModel: HomeViewModelProtocol
    private let homeView: HomeView
        
    init(
        coordinator: AppNavigationCoordinator?,
        networkService: NetworkServiceProtocol,
        viewModel: HomeViewModelProtocol,
        layoutProvider: HomeLayoutProviderProtocol
    ) {
        self.coordinator = coordinator
        self.networkService = networkService
        self.viewModel = viewModel
        self.homeView = HomeView(
            frame: .zero,
            homeViewModel: viewModel,
            layoutProvider: layoutProvider
        )
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        setUpDelegates()
                
    }

}

extension HomeViewController: HomeViewDelegate {
    
    func didSelectUpcomingLaunch(with launchID: String) {
        
        coordinator?.push(
            UpcomingLaunchesDetailViewController(
                coordinator: coordinator,
                networkService: networkService,
                upcomingLaunchID: launchID
            )
        )
        
    }
    
    func didTappedAllUpcomingLaunchesButton(with upcomingLaunches: UpcomingLaunchesModel?) {
        
        coordinator?.push(
            UpcomingLaunchesViewController(
                coordinator: coordinator,
                upcomingLaunches: upcomingLaunches,
                networkService: networkService
            )
        )
        
    }
    
}

private extension HomeViewController {
    
    func setUpController() {
        
        navigationItem.backButtonTitle = ""
        navigationController?.navigationBar.tintColor = .white
        
        view.addSubview(homeView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            homeView.topAnchor.constraint(equalTo: view.topAnchor),
            homeView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            homeView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            homeView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            
        ])
        
    }
    
    func setUpDelegates() {
        homeView.delegate = self
    }
    
}

