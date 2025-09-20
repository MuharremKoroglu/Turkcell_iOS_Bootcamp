//
//  ViewController.swift
//  Generic Onboarding
//
//  Created by Muharrem Köroğlu on 18.09.2025.
//

import UIKit

class OnboardingPageViewController: UIViewController {
    
    private let page: OnboardingPageModel
    private let theme: OnboardingThemeModel
    
    private lazy var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var imageTitleAndDescriptionStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [imageView, titleLabel, descriptionLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 8
        stackView.setCustomSpacing(16, after: titleLabel)
        return stackView
    }()
        
    init(
        page: OnboardingPageModel,
        theme: OnboardingThemeModel
    ) {
        self.page = page
        self.theme = theme
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        configure()
        
    }

}

extension OnboardingPageViewController {
    
    func configure() {
        
        imageView.image = UIImage(named: page.image)
        
        titleLabel.text = page.title
        titleLabel.font = theme.titleFont
        titleLabel.textColor = theme.titleColor
        
        descriptionLabel.text = page.description
        descriptionLabel.font = theme.descriptionFont
        descriptionLabel.textColor = theme.descriptionColor

    }
    
}

private extension OnboardingPageViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        
        view.addSubview(
            imageTitleAndDescriptionStackView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            imageTitleAndDescriptionStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            imageTitleAndDescriptionStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            imageTitleAndDescriptionStackView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
            
            descriptionLabel.leadingAnchor.constraint(equalTo: imageTitleAndDescriptionStackView.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor .constraint(equalTo: imageTitleAndDescriptionStackView.trailingAnchor, constant: -16),
            
            imageView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.4)
            
        ])
        
    }
    
}



