//
//  OnboardingBackgroundStyle.swift
//  OnboardingKit
//
//  Created by Muharrem Köroğlu on 7.10.2025.
//

import UIKit

public enum OnboardingBackgroundStyle {
    case color(UIColor)
    case gradient(colors: [UIColor], startPoint: CGPoint, endPoint: CGPoint)
    case image(UIImage)
}
