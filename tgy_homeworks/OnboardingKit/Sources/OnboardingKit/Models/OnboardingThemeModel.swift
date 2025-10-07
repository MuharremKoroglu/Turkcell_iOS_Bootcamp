//
//  OnboardingTheme.swift
//  Generic Onboarding
//
//  Created by Muharrem Köroğlu on 19.09.2025.
//

import UIKit

public struct OnboardingThemeModel {
    
    public let backgroundStyle: OnboardingBackgroundStyle
    public let titleFont: UIFont
    public let descriptionFont: UIFont
    public let titleColor: UIColor
    public let descriptionColor: UIColor
    public let pageIndicatorTintColor: UIColor
    public let currentPageIndicatorTintColor: UIColor
    public let continueButtonTitle: String
    public let continueButtonTitleFont: UIFont
    public let continueButtonTitleColor: UIColor
    public let continueButtonBackgroundColor: UIColor
    public let continueButtonCornerStyle: UIButton.Configuration.CornerStyle
    public let continueButtonHeight: CGFloat
    public let finalButtonTitle: String
    public let skipButtonTitle: String
    public let skipButtonTitleColor: UIColor
    public let skipAndContinueButtonAnimationInterval: TimeInterval
        
    public init(
        backgroundStyle: OnboardingBackgroundStyle = .color(.systemBackground),
        titleFont: UIFont = .boldSystemFont(ofSize: 24),
        descriptionFont: UIFont = .systemFont(ofSize: 16),
        titleColor: UIColor = .label,
        descriptionColor: UIColor = .secondaryLabel,
        pageIndicatorTintColor: UIColor = .lightGray,
        currentPageIndicatorTintColor: UIColor = .systemBlue,
        continueButtonTitle: String = "Continue",
        continueButtonTitleFont: UIFont = UIFont.boldSystemFont(ofSize: 18),
        continueButtonTitleColor: UIColor = .white,
        continueButtonBackgroundColor: UIColor = .systemBlue,
        continueButtonCornerStyle: UIButton.Configuration.CornerStyle = .capsule,
        continueButtonHeight: CGFloat = 48,
        finalButtonTitle: String = "Get Started",
        skipButtonTitle: String = "Skip",
        skipButtonTitleColor: UIColor = .systemBlue,
        skipAndContinueButtonAnimationInterval: TimeInterval = 0.3
    ) {
        self.backgroundStyle = backgroundStyle
        self.titleFont = titleFont
        self.descriptionFont = descriptionFont
        self.titleColor = titleColor
        self.descriptionColor = descriptionColor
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
