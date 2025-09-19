//
//  OnboardingTheme.swift
//  Generic Onboarding
//
//  Created by Muharrem Köroğlu on 19.09.2025.
//

import UIKit

struct OnboardingThemeModel {
    
    let titleFont: UIFont
    let descriptionFont: UIFont
    let titleColor: UIColor
    let descriptionColor: UIColor
    let buttonBackgroundColor: UIColor
    let buttonTextColor: UIColor
    let pageIndicatorTintColor: UIColor
    let currentPageIndicatorTintColor: UIColor
    let continueButtonTitle: String
    let finalButtonTitle: String
    let skipButtonTitle: String
    let skipButtonDisappearAnimationInterval: TimeInterval
        
    init(
        titleFont: UIFont = .boldSystemFont(ofSize: 24),
        descriptionFont: UIFont = .systemFont(ofSize: 16),
        titleColor: UIColor = .label,
        descriptionColor: UIColor = .secondaryLabel,
        buttonBackgroundColor: UIColor = .systemBlue,
        buttonTextColor: UIColor = .white,
        pageIndicatorTintColor: UIColor = .lightGray,
        currentPageIndicatorTintColor: UIColor = .systemBlue,
        continueButtonTitle: String = "Continue",
        finalButtonTitle: String = "Get Started",
        skipButtonTitle: String = "Skip",
        skipButtonDisappearAnimationInterval: TimeInterval = 0.3
    ) {
        self.titleFont = titleFont
        self.descriptionFont = descriptionFont
        self.titleColor = titleColor
        self.descriptionColor = descriptionColor
        self.buttonBackgroundColor = buttonBackgroundColor
        self.buttonTextColor = buttonTextColor
        self.pageIndicatorTintColor = pageIndicatorTintColor
        self.currentPageIndicatorTintColor = currentPageIndicatorTintColor
        self.continueButtonTitle = continueButtonTitle
        self.finalButtonTitle = finalButtonTitle
        self.skipButtonTitle = skipButtonTitle
        self.skipButtonDisappearAnimationInterval = skipButtonDisappearAnimationInterval
    }
    
}
