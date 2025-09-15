//
//  TicketViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 15.09.2025.
//

import UIKit

class TicketViewController: UIViewController {

    weak var coordinator: AppNavigationCoordinator?
    
    private let ticketView = TicketView(frame: .zero)
    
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
        
        ticketView.configure(with: viewModel)

    }

}

extension TicketViewController: TicketViewDelegate {
    
    func didSaveTicketButtonTapped(_ view: TicketView) {
        coordinator?.popToRoot()
    }
    
}


private extension TicketViewController {
    
    func setUpController() {
        
        navigationItem.backButtonTitle = ""
        navigationController?.navigationBar.tintColor = .white
        
    }
    
    func setUpView() {
                
        view.addSubview(ticketView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            ticketView.topAnchor.constraint(equalTo: view.topAnchor),
            ticketView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            ticketView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            ticketView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
        ])
        
    }
    
    func setUpDelegates() {
        
        ticketView.delegate = self
        
    }
    
}
