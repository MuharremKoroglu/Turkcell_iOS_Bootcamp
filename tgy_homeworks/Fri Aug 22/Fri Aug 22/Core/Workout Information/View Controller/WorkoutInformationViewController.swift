//
//  WorkoutInformationViewController.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import UIKit

class WorkoutInformationViewController: UIViewController {
    
    private let viewModel: UserInformationSharedViewModel
    
    private let workoutInformationView: WorkoutInformationView = WorkoutInformationView(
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
        
        workoutInformationView.delegate = self
        
    }

}

extension WorkoutInformationViewController: WorkoutInformationViewDelegate {
    
    func didTapContinueButton(workoutGoal: GoalType?, workoutDays: [String]?, workoutDuration: Int?) {
        
        viewModel.userInformation.workoutGoal = workoutGoal
        viewModel.userInformation.workoutDays = workoutDays
        viewModel.userInformation.workoutDuration = workoutDuration
        
        let nextVC = RegistrationViewController(viewModel: viewModel)
        navigationController?.pushViewController(nextVC, animated: true)
        
    }
        
}

private extension WorkoutInformationViewController {
    
    func setUpViews() {
        
        view.addSubview(workoutInformationView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            workoutInformationView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            workoutInformationView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            workoutInformationView.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            workoutInformationView.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor)
            
        ])
        
    }
    
}
