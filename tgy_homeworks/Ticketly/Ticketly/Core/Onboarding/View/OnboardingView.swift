//
//  OnboardingViewDelegate.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import UIKit

protocol OnboardingViewDelegate: AnyObject {
    func didTapContinueButton(_ onboardingView: OnboardingView)
}

class OnboardingView: UIView {
    
    weak var delegate: OnboardingViewDelegate?
    
    private let illustrationImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.boldSystemFont(ofSize: 24)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = .accent
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = .systemGray2
        return label
    }()
    
    private let pageIndicators: UIPageControl = {
        let control = UIPageControl()
        control.translatesAutoresizingMaskIntoConstraints = false
        control.currentPageIndicatorTintColor = .accent
        control.pageIndicatorTintColor = .systemGray3
        return control
    }()
    
    private let continueButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.titleAlignment = .center
        config.baseBackgroundColor = .accent
        config.baseForegroundColor = .white
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 32, bottom: 14, trailing: 32)
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var container = incoming
            container.font = UIFont.boldSystemFont(ofSize: 18)
            return container
        }
        
        let button = UIButton(configuration: config, primaryAction: nil)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        addActions()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension OnboardingView {
    
    func configure(
        image: UIImage?,
        title: String,
        description: String,
        buttonTitle: String,
        totalPages: Int,
        currentPage: Int
    ) {
        
        illustrationImageView.image = image
        titleLabel.text = title
        descriptionLabel.text = description
        continueButton.setTitle(buttonTitle, for: .normal)
        pageIndicators.numberOfPages = totalPages
        pageIndicators.currentPage = currentPage
        
    }
    
}

private extension OnboardingView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white
        
        addSubViews(
            illustrationImageView,
            titleLabel,
            descriptionLabel,
            pageIndicators,
            continueButton
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            illustrationImageView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 40),
            illustrationImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            illustrationImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            illustrationImageView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.4),
            
            titleLabel.topAnchor.constraint(equalTo: illustrationImageView.bottomAnchor, constant: 24),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            descriptionLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            descriptionLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
            
            pageIndicators.bottomAnchor.constraint(equalTo: continueButton.topAnchor, constant: -20),
            pageIndicators.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            continueButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -40),
            continueButton.centerXAnchor.constraint(equalTo: centerXAnchor)
            
        ])
        
    }
    
    func addActions() {
        
        continueButton.addTarget(
            self,
            action: #selector(didPrimaryButtonTapped),
            for: .touchUpInside
        )
        
    }
    
    @objc func didPrimaryButtonTapped() {
        delegate?.didTapContinueButton(self)
    }
    
}
