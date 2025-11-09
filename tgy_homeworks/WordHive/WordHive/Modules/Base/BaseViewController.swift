//
//  BaseViewController.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 9.11.2025.
//

import UIKit

class BaseViewController: UIViewController {

    let loadingSharedView = LoadingSharedView(frame: .zero)
    let emptySharedView = EmptySharedView(frame: .zero)

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setupConstraints()
    }
    
    private func setUpController() {
        
        view.addSubViews(
            loadingSharedView,
            emptySharedView
        )
        
    }

    private func setupConstraints() {

        NSLayoutConstraint.activate([
            
            loadingSharedView.topAnchor.constraint(equalTo: view.topAnchor),
            loadingSharedView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingSharedView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingSharedView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            emptySharedView.topAnchor.constraint(equalTo: view.topAnchor),
            emptySharedView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptySharedView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptySharedView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            
        ])
        
    }
}
