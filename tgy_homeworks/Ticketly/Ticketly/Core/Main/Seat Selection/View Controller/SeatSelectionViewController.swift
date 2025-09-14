//
//  SeatSelectionViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import UIKit

class SeatSelectionViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let seatSelectionView = SeatSelectionView(frame: .zero)
    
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
        
        setUpView()
        setUpConstraints()
        
        seatSelectionView.configure(with: viewModel.tripInformation.bus)

    }
    

}

extension SeatSelectionViewController: SeatSelectionViewDelegate {
    
    func didSelectedSeatsAndCountedPrice(
        selectedSeats: Set<SeatModel>?,
        totalPrice: Int?
    ) {
        
        viewModel.tripInformation.selectedSeats = selectedSeats
        viewModel.tripInformation.totalPrice = totalPrice
        
        //TODO: NAVIGATION
        
    }
    
}

private extension SeatSelectionViewController {
    
    func setUpView() {
                
        view.addSubview(seatSelectionView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            seatSelectionView.topAnchor.constraint(equalTo: view.topAnchor),
            seatSelectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            seatSelectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            seatSelectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
        ])
        
    }
    
    func setUpDelegates() {
        
        seatSelectionView.delegate = self
        
    }
    
}
