//
//  LaunchViewController.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 6.10.2025.
//

import UIKit

final class LaunchViewController: UIViewController {
    
    private let launchView = LaunchView(frame: .zero)

    override func viewDidLoad() {
        super.viewDidLoad()
            
        setUpController()
        setUpConstraints()

    }
    
}

private extension LaunchViewController {
    
    func setUpController() {
        
        view.addSubview(launchView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            launchView.topAnchor.constraint(equalTo: view.topAnchor),
            launchView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            launchView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            launchView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

        ])
        
    }
    
}
