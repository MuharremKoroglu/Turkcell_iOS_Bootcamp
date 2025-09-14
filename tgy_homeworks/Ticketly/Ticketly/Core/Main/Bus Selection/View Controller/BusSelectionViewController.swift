//
//  BusSelectionViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import UIKit

class BusSelectionViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let busSelectionView = BusSelectionView(frame: .zero)
    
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
        
        busSelectionView.configure(with: viewModel)

    }
    
}

extension BusSelectionViewController: BusSelectionViewDelegate {
    
    func didSelectBus(bus: BusModel?) {
        viewModel.tripInformation.bus = bus
        
        let vc = SeatSelectionViewController(
            coordinator: coordinator,
            viewModel: viewModel
        )
        coordinator?.push(vc)
    }
    
}

private extension BusSelectionViewController {
    
    func setUpController() {
        
        navigationItem.backButtonTitle = ""
        navigationController?.navigationBar.tintColor = .white
        
    }
    
    func setUpView() {
                
        view.addSubview(busSelectionView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            busSelectionView.topAnchor.constraint(equalTo: view.topAnchor),
            busSelectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            busSelectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            busSelectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
        ])
        
    }
    
    func setUpDelegates() {
        busSelectionView.delegate = self
    }
    
}
