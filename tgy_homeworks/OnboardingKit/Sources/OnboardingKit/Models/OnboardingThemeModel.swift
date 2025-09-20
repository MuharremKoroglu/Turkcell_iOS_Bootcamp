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
    let continueButtonTitleFont: UIFont
    let continueButtonTitleColor: UIColor
    let continueButtonBackgroundColor: UIColor
    let continueButtonCornerStyle: UIButton.Configuration.CornerStyle
    let continueButtonHeight: CGFloat
    let finalButtonTitle: String
    let skipButtonTitle: String
    let skipButtonTitleColor: UIColor
    let skipAndContinueButtonAnimationInterval: TimeInterval
        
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
        continueButtonTitleFont: UIFont = UIFont.boldSystemFont(ofSize: 18),
        continueButtonTitleColor: UIColor = .white,
        continueButtonBackgroundColor: UIColor = .systemBlue,
        continueButtonCornerStyle: UIButton.Configuration.CornerStyle = .capsule,
        continueButtonHeight: CGFloat = 50,
        finalButtonTitle: String = "Get Started",
        skipButtonTitle: String = "Skip",
        skipButtonTitleColor: UIColor = .systemBlue,
        skipAndContinueButtonAnimationInterval: TimeInterval = 0.3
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
        self.continueButtonTitleFont = continueButtonTitleFont
        self.continueButtonTitleColor = continueButtonTitleColor
        self.continueButtonBackgroundColor = continueButtonBackgroundColor
        self.continueButtonCornerStyle = continueButtonCornerStyle
        self.continueButtonHeight = continueButtonHeight
        self.finalButtonTitle = finalButtonTitle
        self.skipButtonTitle = skipButtonTitle
        self.skipButtonTitleColor = skipButtonTitleColor
        self.skipAndContinueButtonAnimationInterval = skipAndContinueButtonAnimationInterval
    }
    
}
