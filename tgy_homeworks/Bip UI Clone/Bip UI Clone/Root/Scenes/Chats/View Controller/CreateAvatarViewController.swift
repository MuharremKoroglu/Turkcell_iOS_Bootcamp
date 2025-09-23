//
//  CreateAvatarViewController.swift
//  Bip UI Clone
//
//  Created by Assistant on 23.09.2025.
//

import UIKit

protocol CreateAvatarViewControllerDelegate: AnyObject {
    func createAvatarViewController(
        _ controller: CreateAvatarViewController,
        didCreateWithConfig config: AvatarConfig
    )
}

final class CreateAvatarViewController: UIViewController {
    
    weak var delegate: CreateAvatarViewControllerDelegate?
        
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    private let contentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 8
        return stackView
    }()
    
    private let nameTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Avatar Name"
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        return label
    }()
    
    private let nameTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "e.g., Wise Assistant"
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .secondarySystemBackground
        textField.font = .systemFont(ofSize: 16)
        textField.heightAnchor.constraint(equalToConstant: 44).isActive = true
        return textField
    }()
    
    private let characterTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Character Definition"
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        return label
    }()
    
    private let characterDescriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Describe the personality of the avatar. (e.g., A patient teacher, a witty friend...)"
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }()
    
    private let characterTextView: UITextView = {
        let textView = UITextView()
        textView.backgroundColor = .secondarySystemBackground
        textView.layer.cornerRadius = 8
        textView.font = .systemFont(ofSize: 16)
        textView.isScrollEnabled = false
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.heightAnchor.constraint(greaterThanOrEqualToConstant: 100).isActive = true
        return textView
    }()
    
    private let interestsTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Interests"
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        return label
    }()
    
    private let interestsDescriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "What topics should it specialize in? (e.g., History, technology, art...)"
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }()
    
    private let interestsTextView: UITextView = {
        let textView = UITextView()
        textView.backgroundColor = .secondarySystemBackground
        textView.layer.cornerRadius = 8
        textView.font = .systemFont(ofSize: 16)
        textView.isScrollEnabled = false
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.heightAnchor.constraint(greaterThanOrEqualToConstant: 80).isActive = true
        return textView
    }()
    
    private let aiModelTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "AI Model"
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        return label
    }()
    
    private let aiModelSegmentedControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["Gemini", "GPT-4", "Llama 3"])
        control.selectedSegmentIndex = 0
        control.backgroundColor = .secondarySystemBackground
        return control
    }()
    
    private let toneTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Tone of Voice"
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        return label
    }()
    
    private let toneSegmentedControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["Professional", "Friendly", "Playful"])
        control.selectedSegmentIndex = 1
        control.backgroundColor = .secondarySystemBackground
        return control
    }()
    
    private let languageTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Language"
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        return label
    }()
    
    private let languageSegmentedControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["Turkish", "English"])
        control.selectedSegmentIndex = 0
        control.backgroundColor = .secondarySystemBackground
        return control
    }()
        
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpView()
        setUpConstraints()
        configureNavButtons()
        setupKeyboardDismiss()
        
    }

}

private extension CreateAvatarViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        title = "Create Your AI Avatar"
        
    }
    
    func configureNavButtons() {
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .cancel,
            target: self,
            action: #selector(
                cancelTapped
            )
        )
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .done,
            target: self,
            action: #selector(
                createTapped
            )
        )
        
    }
    
    func setUpView() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentStackView)
        
        
        contentStackView.addArrangedSubview(nameTitleLabel)
        contentStackView.addArrangedSubview(nameTextField)
        contentStackView.setCustomSpacing(24, after: nameTextField)
        
        contentStackView.addArrangedSubview(characterTitleLabel)
        contentStackView.addArrangedSubview(characterDescriptionLabel)
        contentStackView.addArrangedSubview(characterTextView)
        contentStackView.setCustomSpacing(24, after: characterTextView)
        
        contentStackView.addArrangedSubview(interestsTitleLabel)
        contentStackView.addArrangedSubview(interestsDescriptionLabel)
        contentStackView.addArrangedSubview(interestsTextView)
        contentStackView.setCustomSpacing(24, after: interestsTextView)
        
        contentStackView.addArrangedSubview(aiModelTitleLabel)
        contentStackView.addArrangedSubview(aiModelSegmentedControl)
        contentStackView.setCustomSpacing(24, after: aiModelSegmentedControl)
        
        contentStackView.addArrangedSubview(toneTitleLabel)
        contentStackView.addArrangedSubview(toneSegmentedControl)
        contentStackView.setCustomSpacing(24, after: toneSegmentedControl)
        
        contentStackView.addArrangedSubview(languageTitleLabel)
        contentStackView.addArrangedSubview(languageSegmentedControl)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentStackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 20),
            contentStackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            contentStackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            contentStackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -20),
            contentStackView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -32)
            
        ])
        
    }
        
    @objc private func cancelTapped() {
        dismiss(animated: true)
    }
    
    @objc private func createTapped() {
        
        let selectedModel = aiModelSegmentedControl.titleForSegment(at: aiModelSegmentedControl.selectedSegmentIndex) ?? "Gemini"
        let selectedTone = toneSegmentedControl.titleForSegment(at: toneSegmentedControl.selectedSegmentIndex) ?? "Friendly"
        let selectedLanguage = languageSegmentedControl.titleForSegment(at: languageSegmentedControl.selectedSegmentIndex) ?? "Turkish"
        
        
        let config = AvatarConfig(
            nickname: nameTextField.text,
            character: characterTextView.text,
            interests: interestsTextView.text,
            aiModel: selectedModel,
            tone: selectedTone,
            language: selectedLanguage
        )
        
        delegate?.createAvatarViewController(self, didCreateWithConfig: config)
        
        dismiss(animated: true)
    }
    
    func setupKeyboardDismiss() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
}

