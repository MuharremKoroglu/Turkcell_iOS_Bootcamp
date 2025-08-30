//
//  ContactInformationView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import UIKit

class ContactInformationView: UIView {
    
    weak var delegate: ContactInformationViewDelegate?
    
    private let titleLabel: CustomUILabel = CustomUILabel(
        labelText: "Contact Information",
        labelFont: UIFont.systemFont(ofSize: 22, weight: .bold)
    )
    
    private let subtitleLabel: CustomUILabel = CustomUILabel(
        labelText: "Just a few details to stay connected with you.",
        labelFont: UIFont.systemFont(ofSize: 15, weight: .bold),
        labelTextColor: .systemGray
    )
    
    private let titleAndSubtitleStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 7
    )
    
    private let phoneNumberLabel: CustomUILabel = CustomUILabel(
        labelText: "Phone Number",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let phoneNumberTextField: CustomUITextField = CustomUITextField()
    
    private let phoneStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let emailLabel: CustomUILabel = CustomUILabel(
        labelText: "Email",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let emailTextField: CustomUITextField = CustomUITextField()
    
    private let emailStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let homeAddressLabel: CustomUILabel = CustomUILabel(
        labelText: "Home Address",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let homeAddressTextView: CustomUITextView = CustomUITextView()

    private let continueButton: CustomUIButton = {
        let continueButton = CustomUIButton(
            buttonTitle: "Continue 🚀",
            buttonColor: .systemTeal,
        )
        continueButton.isEnabled = false
        return continueButton
    }()
    
    private let textViewGuide = UILayoutGuide()

    override init(frame: CGRect) {
        
        super.init(frame: frame)
        
        translatesAutoresizingMaskIntoConstraints = false
        
        setUpView()
        setUpConstraints()
        
        homeAddressTextView.delegate = self
        
        phoneNumberTextField.addTarget(
            self,
            action: #selector(
                textFieldsDidChange
            ),
            for: .editingChanged
        )
        emailTextField.addTarget(
            self,
            action: #selector(
                textFieldsDidChange
            ),
            for: .editingChanged
        )
        
        continueButton.addTarget(
            self,
            action: #selector(didContinueButtonTapped),
            for: .touchUpInside
        )
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension ContactInformationView: UITextViewDelegate {
    
    func textViewDidChange(_ textView: UITextView) {
        textFieldsDidChange()
    }
    
}

private extension ContactInformationView {
    
    func setUpView() {
        
        addLayoutGuide(textViewGuide)
        
        addSubViews(
            titleAndSubtitleStackView,
            phoneStackView,
            emailStackView,
            homeAddressLabel,
            homeAddressTextView,
            continueButton
        )
        
        titleAndSubtitleStackView.addArrangedSubview(titleLabel)
        titleAndSubtitleStackView.addArrangedSubview(subtitleLabel)
        
        phoneStackView.addArrangedSubview(phoneNumberLabel)
        phoneStackView.addArrangedSubview(phoneNumberTextField)
        
        emailStackView.addArrangedSubview(emailLabel)
        emailStackView.addArrangedSubview(emailTextField)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            titleAndSubtitleStackView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            titleAndSubtitleStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleAndSubtitleStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            phoneStackView.topAnchor.constraint(equalTo: titleAndSubtitleStackView.bottomAnchor, constant: 24),
            phoneNumberTextField.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            phoneNumberTextField.heightAnchor.constraint(lessThanOrEqualToConstant: 60),
            phoneNumberTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            phoneNumberTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            emailStackView.topAnchor.constraint(equalTo: phoneStackView.bottomAnchor, constant: 24),
            emailTextField.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            emailTextField.heightAnchor.constraint(lessThanOrEqualToConstant: 60),
            emailTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            emailTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            homeAddressLabel.topAnchor.constraint(equalTo: emailStackView.bottomAnchor, constant: 24),
            homeAddressLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            
            textViewGuide.topAnchor.constraint(equalTo: homeAddressLabel.bottomAnchor, constant: 15),
            textViewGuide.bottomAnchor.constraint(equalTo: continueButton.topAnchor, constant: -15),
            
            homeAddressTextView.centerYAnchor.constraint(equalTo: textViewGuide.centerYAnchor),
            homeAddressTextView.heightAnchor.constraint(equalTo: textViewGuide.heightAnchor),
            homeAddressTextView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            homeAddressTextView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            continueButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16),
            continueButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
            
        ])
        
    }
    
    @objc func textFieldsDidChange() {
        
        let isPhoneNumberEmpty = phoneNumberTextField.text?.isEmpty ?? true
        let isEmailEmpty = emailTextField.text?.isEmpty ?? true
        let isAddressEmpty = homeAddressTextView.text.isEmpty
        
        continueButton.isEnabled = !(isPhoneNumberEmpty || isEmailEmpty || isAddressEmpty)
    }
    
    @objc func didContinueButtonTapped() {
        
        delegate?.didTapContinueButton(
            phoneNumber: phoneNumberTextField.text,
            email: emailTextField.text,
            homeAddress: homeAddressTextView.text
        )
        
    }
    
}
