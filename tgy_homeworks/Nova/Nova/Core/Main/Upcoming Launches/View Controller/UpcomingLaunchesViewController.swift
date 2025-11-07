//
//  UpcomingLaunchesViewController.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit
import NetworkKit

final class UpcomingLaunchesViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let upcomingLaunchesView: UpcomingLaunchesView
    private let networkService: NetworkServiceProtocol
    
    init(
        coordinator: AppNavigationCoordinator?,
        upcomingLaunches: UpcomingLaunchesModel?,
        networkService: NetworkServiceProtocol
    ) {
        self.coordinator = coordinator
        self.upcomingLaunchesView = UpcomingLaunchesView(
            frame: .zero,
            upcomingLaunchesViewModel: UpcomingLaunchesViewModel(
                upcomingLaunches: upcomingLaunches
            )
        )
        self.networkService = networkService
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

extension UpcomingLaunchesViewController: UpcomingLaunchesViewDelegate {
    
    func didTappedUpcomingLaunch(with launchID: String) {
        
        print("Launch id : \(launchID)")
        
        coordinator?.push(
            UpcomingLaunchesDetailViewController(
                coordinator: coordinator,
                networkService: networkService,
                upcomingLaunchID: launchID
            )
        )
        
    }
    
}

private extension UpcomingLaunchesViewController {
    
    func setUpController() {
        
        navigationItem.backButtonTitle = ""
        navigationController?.navigationBar.tintColor = .white
        
        view.addSubview(upcomingLaunchesView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            upcomingLaunchesView.topAnchor.constraint(equalTo: view.topAnchor),
            upcomingLaunchesView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            upcomingLaunchesView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            upcomingLaunchesView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            
        ])
        
    }
    
    func setUpDelegates() {
        upcomingLaunchesView.delegate = self
    }
    
    
}
