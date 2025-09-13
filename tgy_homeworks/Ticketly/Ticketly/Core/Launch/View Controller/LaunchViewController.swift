//
//  LaunchViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import UIKit

class LaunchViewController: UIViewController {
    
    private let launchView = LaunchView(frame: .zero)

    override func viewDidLoad() {
        super.viewDidLoad()
            
        setUpView()
        setUpConstraints()

    }
    
}

private extension LaunchViewController {
    
    func setUpView() {
        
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
