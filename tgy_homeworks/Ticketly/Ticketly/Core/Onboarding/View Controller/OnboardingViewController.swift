//
//  OnboardingViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import UIKit

protocol OnboardingViewControllerDelegate: AnyObject {
    func onboardingDidFinish(_ controller: OnboardingViewController)
}

class OnboardingViewController: UIViewController {
    
    weak var delegate: OnboardingViewControllerDelegate?
    
    private let onboardingView = OnboardingView(frame: .zero)
    
    private var currentIndex: Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpView()
        setUpConstraints()
        setUpDelegates()
        updateOnboardingPage()
        
    }
    
}

extension OnboardingViewController: OnboardingViewDelegate {
    
    func didTapContinueButton(_ onboardingView: OnboardingView) {
        
        if currentIndex < OnboardingType.allCases.count - 1 {
            
            currentIndex += 1
            updateOnboardingPage()
            
        } else {
            
            delegate?.onboardingDidFinish(self)
            
        }
        
    }

}

private extension OnboardingViewController {
    
    func setUpView() {
        
        view.addSubview(onboardingView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            onboardingView.topAnchor.constraint(equalTo: view.topAnchor),
            onboardingView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            onboardingView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            onboardingView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            
        ])
        
    }
    
    func setUpDelegates() {
        
        onboardingView.delegate = self
        
    }
    
    func updateOnboardingPage() {
        
        let page = OnboardingType.allCases[currentIndex]
        
        UIView.transition(
            with: onboardingView,
            duration: 0.4,
            options: .transitionCrossDissolve
        ) { [weak self] in
            
            guard let self else {return}
            
            self.onboardingView.configure(
                image: UIImage(named: page.imageName),
                title: page.title,
                description: page.description,
                buttonTitle: page.buttonTitle,
                totalPages: OnboardingType.allCases.count,
                currentPage: self.currentIndex
            )
        }

    }

}
