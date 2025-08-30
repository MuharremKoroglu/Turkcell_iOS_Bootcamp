//
//  PersonalInformationsView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 25.08.2025.
//

import UIKit

class PersonalInformationView: UIView {
    
    weak var delegate: PersonalInformationViewDelegate?
    weak var imageDelegate: PersonalInformationImageDelegate?
    
    private let titleLabel: CustomUILabel = CustomUILabel(
        labelText: "Personal Information",
        labelFont: UIFont.systemFont(ofSize: 22, weight: .bold)
    )
    
    private let subtitleLabel: CustomUILabel = CustomUILabel(
        labelText: "Let’s start by getting to know you better.",
        labelFont: UIFont.systemFont(ofSize: 15, weight: .bold),
        labelTextColor: .systemGray
    )
    
    private let titleAndSubtitleStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 7
    )
    
    private let profileImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.image = UIImage(systemName: "person.circle.fill")
        imageView.layer.borderColor = UIColor.systemGray4.cgColor
        imageView.layer.borderWidth = 3
        imageView.clipsToBounds = true
        imageView.isUserInteractionEnabled = true
        return imageView
    }()
    
    private let nameLabel: CustomUILabel = CustomUILabel(
        labelText: "Name",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let nameTextField: CustomUITextField = CustomUITextField()
    
    private let nameStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let surnameLabel: CustomUILabel = CustomUILabel(
        labelText: "Surname",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let surnameTextField: CustomUITextField = CustomUITextField()
    
    private let surnameStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let genderLabel: CustomUILabel = CustomUILabel(
        labelText: "Gender",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let genderSegmentedControl: UISegmentedControl = {
        let segmentedControl = UISegmentedControl(items: GenderType.allCases.map({ $0.genderTitle }))
        segmentedControl.selectedSegmentTintColor = .systemTeal
        segmentedControl.selectedSegmentIndex = 0
        return segmentedControl
    }()
    
    private let genderStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let dateOfBirthLabel: CustomUILabel = CustomUILabel(
        labelText: "Date of Birth",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let dateOfBirthTextField: CustomUITextField = CustomUITextField(
        textFieldClearButtonMode: .never
    )
    
    private let dateOfBirthPicker: UIDatePicker = {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .inline
        datePicker.maximumDate = Date()
        return datePicker
    }()
    
    private let dateOfBirthStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let continueButton: CustomUIButton = {
        let continueButton = CustomUIButton(
            buttonTitle: "Continue 🚀",
            buttonColor: .systemTeal,
        )
        continueButton.isEnabled = false
        return continueButton
    }()
    
    override init(frame: CGRect) {
        
        super.init(frame: frame)
        
        translatesAutoresizingMaskIntoConstraints = false
        
        setUpView()
        setUpConstraints()
        createKeyboardToolbar()
        
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(imageTapped)
        )
        
        profileImageView.addGestureRecognizer(tapGesture)
        
        nameTextField.addTarget(
            self,
            action: #selector(textFieldsDidChange),
            for: .editingChanged
        )
        surnameTextField.addTarget(
            self,
            action: #selector(textFieldsDidChange),
            for: .editingChanged
        )
        dateOfBirthPicker.addTarget(
            self,
            action: #selector(dateChanged),
            for: .valueChanged
        )
        continueButton.addTarget(
            self,
            action: #selector(didContinueButtonTapped),
            for: .touchUpInside
        )
        
        dateOfBirthTextField.inputView = dateOfBirthPicker
                
        dateOfBirthTextField.text = DateFormatter.formatDateToLongVersion.string(
            from: dateOfBirthPicker.date
        )
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        profileImageView.layer.cornerRadius = profileImageView.frame.width / 2
    }
    
}

extension PersonalInformationView {
    
    func setProfileImage(_ image: UIImage) {
        profileImageView.image = image
    }
    
}

private extension PersonalInformationView {
    
    func setUpView() {
        
        addSubViews(
            titleAndSubtitleStackView,
            profileImageView,
            nameStackView,
            surnameStackView,
            genderStackView,
            dateOfBirthStackView,
            continueButton
        )
        
        titleAndSubtitleStackView.addArrangedSubview(titleLabel)
        titleAndSubtitleStackView.addArrangedSubview(subtitleLabel)
        
        nameStackView.addArrangedSubview(nameLabel)
        nameStackView.addArrangedSubview(nameTextField)
        
        surnameStackView.addArrangedSubview(surnameLabel)
        surnameStackView.addArrangedSubview(surnameTextField)
        
        genderStackView.addArrangedSubview(genderLabel)
        genderStackView.addArrangedSubview(genderSegmentedControl)
        
        dateOfBirthStackView.addArrangedSubview(dateOfBirthLabel)
        dateOfBirthStackView.addArrangedSubview(dateOfBirthTextField)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            titleAndSubtitleStackView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            titleAndSubtitleStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleAndSubtitleStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            profileImageView.topAnchor.constraint(equalTo: titleAndSubtitleStackView.bottomAnchor, constant: 24),
            profileImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            profileImageView.widthAnchor.constraint(equalToConstant: 150),
            profileImageView.heightAnchor.constraint(equalToConstant: 150),
            
            nameStackView.topAnchor.constraint(equalTo: profileImageView.bottomAnchor, constant: 24),
            nameTextField.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            nameTextField.heightAnchor.constraint(lessThanOrEqualToConstant: 60),
            nameTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            nameTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            surnameStackView.topAnchor.constraint(equalTo: nameStackView.bottomAnchor, constant: 24),
            surnameTextField.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            surnameTextField.heightAnchor.constraint(lessThanOrEqualToConstant: 60),
            surnameTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            surnameTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            genderStackView.topAnchor.constraint(equalTo: surnameStackView.bottomAnchor, constant: 24),
            genderSegmentedControl.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            genderSegmentedControl.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            dateOfBirthStackView.topAnchor.constraint(equalTo: genderStackView.bottomAnchor, constant: 24),
            dateOfBirthTextField.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            dateOfBirthTextField.heightAnchor.constraint(lessThanOrEqualToConstant: 60),
            dateOfBirthTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            dateOfBirthTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            continueButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16),
            continueButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
            
        ])
        
    }
    
    func createKeyboardToolbar() {
        
        let toolBar = UIToolbar()
        toolBar.sizeToFit()
        
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(dismissPicker))
        
        toolBar.setItems([flexibleSpace, doneButton], animated: false)
        
        toolBar.isUserInteractionEnabled = true
        
        dateOfBirthTextField.inputAccessoryView = toolBar
        
    }
    
    @objc private func dismissPicker() {
        self.endEditing(true)
    }
    
    @objc func imageTapped() {
        imageDelegate?.didTapProfileImage()
    }
    
    @objc func textFieldsDidChange() {
        let isNameEmpty = nameTextField.text?.isEmpty ?? true
        let isSurnameEmpty = surnameTextField.text?.isEmpty ?? true
        
        continueButton.isEnabled = !(isNameEmpty || isSurnameEmpty)
    }
    
    @objc private func dateChanged() {
        dateOfBirthTextField.text = DateFormatter.formatDateToLongVersion.string(from: dateOfBirthPicker.date)
    }
    
    @objc func didContinueButtonTapped() {
        
        delegate?.didTapContinueButton(
            userImage: profileImageView.image,
            name: nameTextField.text,
            surname: surnameTextField.text,
            gender: GenderType.allCases[genderSegmentedControl.selectedSegmentIndex],
            dateOfBirth: dateOfBirthPicker.date
        )
        
    }
    
}


