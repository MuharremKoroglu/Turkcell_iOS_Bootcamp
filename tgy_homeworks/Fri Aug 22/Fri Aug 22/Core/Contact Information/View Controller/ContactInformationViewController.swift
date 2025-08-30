//
//  ContactInformationViewController.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import UIKit

class ContactInformationViewController: UIViewController {
    
    private let viewModel: UserInformationSharedViewModel
    
    private let contactInformationView: ContactInformationView = ContactInformationView(
        frame: .zero
    )
    
    init(viewModel: UserInformationSharedViewModel) {
        self.viewModel = viewModel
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
        
        contactInformationView.delegate = self
    }

}

extension ContactInformationViewController: ContactInformationViewDelegate {
    
    func didTapContinueButton(phoneNumber: String?, email: String?, homeAddress: String?) {
        
        viewModel.userInformation.phoneNumber = phoneNumber
        viewModel.userInformation.email = email
        viewModel.userInformation.homeAddress = homeAddress
        
        let nextVC = PhysicalInformationViewController(
            viewModel: viewModel
        )
        
        navigationController?.pushViewController(nextVC, animated: true)
    }

}

private extension ContactInformationViewController {
    
    func setUpViews() {
        
        view.addSubview(contactInformationView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            contactInformationView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            contactInformationView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            contactInformationView.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            contactInformationView.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor)
            
        ])
        
    }
    
}
