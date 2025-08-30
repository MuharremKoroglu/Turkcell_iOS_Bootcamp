//
//  RegistrationViewController.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 29.08.2025.
//

import UIKit
import SwiftUI

class RegistrationViewController: UIViewController {
    
    private let viewModel: UserInformationSharedViewModel
    
    private let registrationSwiftUIView: UIHostingController<RegistrationSwiftUIView>
    
    init(viewModel: UserInformationSharedViewModel) {
        self.viewModel = viewModel
        self.registrationSwiftUIView = UIHostingController(rootView: RegistrationSwiftUIView(viewModel: viewModel))
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        navigationItem.backButtonTitle = ""
        
        setUpViews()
        setUpConstraints()
    }
    
}

private extension RegistrationViewController {
    
    func setUpViews() {
        
        addChild(registrationSwiftUIView)
        registrationSwiftUIView.didMove(toParent: self)
        
        view.addSubViews(
            registrationSwiftUIView.view
        )
        
    }
    
    func setUpConstraints() {
        
        registrationSwiftUIView.view.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            registrationSwiftUIView.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            registrationSwiftUIView.view.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            registrationSwiftUIView.view.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            registrationSwiftUIView.view.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor)
            
        ])
        
    }
    
}
