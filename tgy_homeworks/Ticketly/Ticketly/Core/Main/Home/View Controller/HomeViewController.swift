//
//  ViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import UIKit

class HomeViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let homeView = HomeView(frame: .zero)
    
    init(coordinator: AppNavigationCoordinator?) {
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpView()
        setUpConstraints()
        setUpDelegates()
        
    }


}

extension HomeViewController: HomeViewDelegate {
    
    func didFinishBooking(_ view: HomeView) {
        let vc = BusSelectionViewController(coordinator: coordinator)
        coordinator?.push(vc)
    }
    
}

private extension HomeViewController {
    
    func setUpView() {
        
        view.addSubview(homeView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            homeView.topAnchor.constraint(equalTo: view.topAnchor),
            homeView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            homeView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            homeView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
        ])

    }
    
    func setUpDelegates() {
        
        homeView.delegate = self
        
    }
    
}

