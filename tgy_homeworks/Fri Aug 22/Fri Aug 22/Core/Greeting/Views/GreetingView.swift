//
//  GreetingView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 26.08.2025.
//

import UIKit

class GreetingView: UIView {
    
    weak var delegate: GreetingViewDelegate?
    
    private let animation: AnimationSharedView = AnimationSharedView(
        animationName: "greeting_animation"
    )
    
    private let welcomeLabel: CustomUILabel = CustomUILabel(
        labelText: "Welcome to",
        labelFont: UIFont.preferredFont(forTextStyle: .largeTitle),
    )
    
    private let appNameLabel: CustomUILabel = CustomUILabel(
        labelText: "FitGate",
        labelFont: UIFont.systemFont(ofSize: 32, weight: .heavy),
    )
    
    private let welcomeStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .center,
        componentSpacing: 5
    )
    
    private let greetingMessageLabel: CustomUILabel = CustomUILabel(
        labelText: "Your personal gateway to fitness – set goals, track progress, and stay motivated every step of the way.",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
        labelTextColor: .systemGray2,
        labelTextAlignment: .center
    )
    
    private let startYourJourneyButton: CustomUIButton = CustomUIButton(
        buttonTitle: "Start Your Journey 🚀",
        buttonColor: .systemTeal,
    )
    
    private let messageGuide = UILayoutGuide()
    
    override init(frame: CGRect) {
        
        super.init(frame: frame)
        
        translatesAutoresizingMaskIntoConstraints = false
        
        setUpView()
        setUpConstraints()
        
        startYourJourneyButton.addTarget(
            self,
            action: #selector(didTapLetsStartButton),
            for: .touchUpInside
        )
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension GreetingView {
    
    func setUpView() {
        
        addLayoutGuide(messageGuide)
        
        addSubViews(
            animation,
            welcomeStackView,
            greetingMessageLabel,
            startYourJourneyButton
        )
        
        welcomeStackView.addArrangedSubview(welcomeLabel)
        welcomeStackView.addArrangedSubview(appNameLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            animation.topAnchor.constraint(equalTo: topAnchor),
            animation.leadingAnchor.constraint(equalTo: leadingAnchor),
            animation.trailingAnchor.constraint(equalTo: trailingAnchor),
            animation.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.5),
            
            welcomeStackView.topAnchor.constraint(equalTo: animation.bottomAnchor, constant: 10),
            welcomeStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            messageGuide.topAnchor.constraint(equalTo: welcomeStackView.bottomAnchor),
            messageGuide.bottomAnchor.constraint(equalTo: startYourJourneyButton.topAnchor),
            
            greetingMessageLabel.centerYAnchor.constraint(equalTo: messageGuide.centerYAnchor),
            greetingMessageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            greetingMessageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            startYourJourneyButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16),
            startYourJourneyButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            startYourJourneyButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)

        ])
        
    }
    
    @objc func didTapLetsStartButton() {
        
        delegate?.didTapLetsStart(self)
        
    }
    
    
}
