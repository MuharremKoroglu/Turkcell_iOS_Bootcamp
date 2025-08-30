//
//  ViewController.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 25.08.2025.
//

import UIKit

class PersonalInformationViewController: UIViewController {
    
    private let viewModel: UserInformationSharedViewModel
    
    private let personalInformationView: PersonalInformationView = PersonalInformationView(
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
        
        personalInformationView.delegate = self
        personalInformationView.imageDelegate = self
    }

}

extension PersonalInformationViewController : PersonalInformationViewDelegate {
    
    func didTapContinueButton(
        userImage: UIImage?,
        name: String?,
        surname: String?,
        gender: GenderType?,
        dateOfBirth: Date?
    ) {
        viewModel.userInformation.image = userImage
        viewModel.userInformation.name = name
        viewModel.userInformation.surname = surname
        viewModel.userInformation.gender = gender
        viewModel.userInformation.dateOfBirth = dateOfBirth
        
        let nextVC = ContactInformationViewController(
            viewModel: viewModel
        )
        
        navigationController?.pushViewController(nextVC, animated: true)
    }

}

extension PersonalInformationViewController: PersonalInformationImageDelegate {
    
    func didTapProfileImage() {
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary
        present(picker, animated: true)
    }
    
}

extension PersonalInformationViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]
    ) {
        if let selectedImage = info[.originalImage] as? UIImage {
            personalInformationView.setProfileImage(selectedImage)
        }
        picker.dismiss(animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
    
}

private extension PersonalInformationViewController {
    
    func setUpViews() {
        
        view.addSubview(personalInformationView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            personalInformationView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            personalInformationView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            personalInformationView.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            personalInformationView.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor)
            
        ])
        
    }
    
}

