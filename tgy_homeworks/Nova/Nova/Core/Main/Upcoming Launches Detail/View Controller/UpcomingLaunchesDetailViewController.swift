//
//  UpcomingLaunchesDetailViewController.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit
import NetworkKit

final class UpcomingLaunchesDetailViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let upcomingLaunchesDetailView: UpcomingLaunchesDetailView
    
    init(
        coordinator: AppNavigationCoordinator?,
        networkService: NetworkServiceProtocol,
        upcomingLaunchID: String
    ) {
        self.coordinator = coordinator
        self.upcomingLaunchesDetailView = UpcomingLaunchesDetailView(
            frame: .zero,
            upcomingLaunchesDetailViewModel: UpcomingLaunchesDetailViewModel(
                networkService: networkService,
                launchID: upcomingLaunchID
            )
        )
        super.init(nibName: nil,bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setUpController()
        setUpConstraints()
    }


}

private extension UpcomingLaunchesDetailViewController {
    
    func setUpController() {
        
        view.addSubview(upcomingLaunchesDetailView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            upcomingLaunchesDetailView.topAnchor.constraint(equalTo: view.topAnchor),
            upcomingLaunchesDetailView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            upcomingLaunchesDetailView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            upcomingLaunchesDetailView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            
        ])
        
    }
    
}
