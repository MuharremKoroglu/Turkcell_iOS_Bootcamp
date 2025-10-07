//
//  OnboardingPageModel.swift
//  Generic Onboarding
//
//  Created by Muharrem Köroğlu on 19.09.2025.
//

import Foundation

public struct OnboardingPageModel {
    
    public let image: String
    public let title: String
    public let description: String
    
    public init(image: String, title: String, description: String) {
        self.image = image
        self.title = title
        self.description = description
    }
    
}
