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
    
    private let viewModel: MainSharedViewModel
    
    init(
        coordinator: AppNavigationCoordinator?,
        viewModel: MainSharedViewModel
    ) {
        self.coordinator = coordinator
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpView()
        setUpConstraints()
        setUpDelegates()
        
    }


}

extension HomeViewController: HomeViewDelegate {
    
    func didFinishBooking(
        tripType: TripType?,
        departure: String?,
        destination: String?,
        departDate: Date?,
        returnDate: Date?
    ) {

        viewModel.tripInformation.type = tripType
        viewModel.tripInformation.departure = departure
        viewModel.tripInformation.destination = destination
        viewModel.tripInformation.departureDate = departDate
        viewModel.tripInformation.returnDate = returnDate
        
        let vc = BusSelectionViewController(
            coordinator: coordinator,
            viewModel: viewModel
        )
        
        coordinator?.push(vc)
        
    }
    
}

private extension HomeViewController {
    
    func setUpController() {
        
        navigationItem.backButtonTitle = ""
        navigationController?.navigationBar.tintColor = .white
        
    }
    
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

