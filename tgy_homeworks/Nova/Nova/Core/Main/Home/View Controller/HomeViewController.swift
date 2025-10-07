//
//  ViewController.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 6.10.2025.
//

import UIKit

final class HomeViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    private let gradient = BackgroundSharedGradientLayer()
    
    init(
        coordinator: AppNavigationCoordinator?,
    ) {
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.layer.insertSublayer(gradient, at: 0)
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradient.frame = view.bounds
    }


}

