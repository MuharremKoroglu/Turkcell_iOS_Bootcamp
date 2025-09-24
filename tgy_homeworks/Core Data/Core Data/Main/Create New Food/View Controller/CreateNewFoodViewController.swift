//
//  CreateNewFoodViewController.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import UIKit

class CreateNewFoodViewController: UIViewController {
    
    private lazy var foodImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "square.and.arrow.up")
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        return imageView
    }()
    
    private lazy var foodNameTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Write you food name"
        textField.borderStyle = .roundedRect
        return textField
    }()
    
    private lazy var saveButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.cornerStyle = .capsule
        config.baseBackgroundColor = .systemBlue
        config.baseForegroundColor = .white
        config.title = "Save"
        config.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16)
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var cookImageNameAndSaveButtonStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [foodImageView, foodNameTextField, saveButton])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 32
        return stackView
    }()
    
    private let databaseManager: DatabaseManager
    
    init(databaseManager: DatabaseManager) {
        self.databaseManager = databaseManager
        super.init(nibName: nil, bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        setUpController()
        setUpViews()
        setUpConstraints()
        setUpGestureRecognizers()
        
    }
    
    

}

extension CreateNewFoodViewController: UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if let selectedImage = info[.originalImage] as? UIImage {
            foodImageView.image = selectedImage
        }
        
        picker.dismiss(animated: true)
        
    }
    
}

private extension CreateNewFoodViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        title = "New Food"
        
    }
    
    func setUpViews() {
        
        view.addSubview(cookImageNameAndSaveButtonStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cookImageNameAndSaveButtonStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cookImageNameAndSaveButtonStackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            foodImageView.heightAnchor.constraint(equalToConstant: 120),
            foodImageView.widthAnchor.constraint(equalToConstant: 150)
            
        ])
        
    }
    
    func setUpGestureRecognizers() {
        
        let recognizer = UITapGestureRecognizer(target: self, action: #selector(foodImageViewTapped))
        foodImageView.addGestureRecognizer(recognizer)
    }
    
    
    @objc func foodImageViewTapped() {
        
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary
        present(picker, animated: true)
        
    }
    
    @objc func saveButtonTapped() {
        
        guard let foodImageData = foodImageView.image?.jpegData(compressionQuality: 0.5),
              let foodName = foodNameTextField.text,
              !foodName.isEmpty else {
            AlertManager.shared.presentAlert(on: self, type: .emptyFields)
            return
        }
        
        let newFood = FoodModel(
            foodID: UUID(),
            foodImage: foodImageData,
            foodName: foodName,
        )
        
        databaseManager.create(food: newFood) { [weak self] result in
            guard let self else {return}
            
            switch result {
                
            case .success(_):
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self.navigationController?.popViewController(animated: true)
                    self.foodImageView.image = UIImage(systemName: "square.and.arrow.up")
                    self.foodNameTextField.text = ""
                    self.foodNameTextField.resignFirstResponder()
                }
                
            case .failure(let error):
                
                AlertManager.shared.presentAlert(on: self, type: .savingError)
                
                print("Saving Error: \(error)")
                
            }
            
        }
        
    }
    
    
}
