//
//  PhysicalInformationViewController.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import UIKit

class PhysicalInformationViewController: UIViewController {
    
    private let viewModel: UserInformationSharedViewModel
    
    private let physicalInformationView: PhysicalInformationView = PhysicalInformationView(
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
        
        physicalInformationView.delegate = self
    }

}

extension PhysicalInformationViewController: PhysicalInformationViewDelegate {
    
    func didTapContinueButton(
        height: Int?,
        weight: Int?,
        antigenType: AntigenType?,
        rhFactor: RhFactorType?,
        medicalHistory: String?
    ) {
        
        viewModel.userInformation.height = height
        viewModel.userInformation.weight = weight
        viewModel.userInformation.antigenType = antigenType
        viewModel.userInformation.rhFactor = rhFactor
        viewModel.userInformation.medicalHistory = medicalHistory
        
        let nextVC = WorkoutInformationViewController(viewModel: viewModel)
        navigationController?.pushViewController(nextVC, animated: true)
    }
    
}

private extension PhysicalInformationViewController {
    
    func setUpViews() {
        
        view.addSubview(physicalInformationView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            physicalInformationView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            physicalInformationView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            physicalInformationView.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            physicalInformationView.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor)
            
        ])
        
    }
    
}
