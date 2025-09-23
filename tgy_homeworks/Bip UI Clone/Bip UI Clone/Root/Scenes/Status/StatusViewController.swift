//
//  StatusViewController.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import UIKit

final class StatusViewController: UIViewController {
    
	private let empty = EmptyStateView()
	
	override func viewDidLoad() {
		super.viewDidLoad()

        setUpController()
		setUpView()
		setUpConstraints()
        
	}
}

private extension StatusViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        title = "Status"
        navigationItem.largeTitleDisplayMode = .never
        
    }
    
	func setUpView() {
        
		view.addSubview(empty)
        
	}
	
	func setUpConstraints() {
        
		NSLayoutConstraint.activate([
			empty.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
			empty.leadingAnchor.constraint(equalTo: view.leadingAnchor),
			empty.trailingAnchor.constraint(equalTo: view.trailingAnchor),
			empty.bottomAnchor.constraint(equalTo: view.bottomAnchor)
		])
        
	}
    
}
