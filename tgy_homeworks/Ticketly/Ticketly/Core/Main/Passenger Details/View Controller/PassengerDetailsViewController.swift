//
//  PassengerDetailViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import UIKit

class PassengerDetailsViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let viewModel: MainSharedViewModel
    
    private let passengerDetailsView = PassengerDetailsView(frame: .zero)
        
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

        setUpView()
        setUpConstraints()
        setUpDelegates()
        
        passengerDetailsView.configure(with: viewModel)
        
    }

}

extension PassengerDetailsViewController: PassengerDetailsViewDelegate {
    
    
    func didFilledPassengerDetails(passengers: [PassengerModel]?) {
        
        viewModel.tripInformation.passengers = passengers
        
        //TODO: Tasarımdan sonra coordinator.push ile diğer ekrana geçilecek.
        
    }
    
}

private extension PassengerDetailsViewController {
    
    func setUpView() {
                
        view.addSubview(passengerDetailsView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            passengerDetailsView.topAnchor.constraint(equalTo: view.topAnchor),
            passengerDetailsView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            passengerDetailsView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            passengerDetailsView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
        ])
        
    }
    
    func setUpDelegates() {
        
        passengerDetailsView.delegate = self
        
    }
    
}
