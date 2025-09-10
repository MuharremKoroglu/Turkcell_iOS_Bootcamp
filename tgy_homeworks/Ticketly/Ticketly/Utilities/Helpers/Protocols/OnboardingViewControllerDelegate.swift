//
//  OnboardingViewControllerDelegate.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import Foundation

protocol OnboardingViewControllerDelegate: AnyObject {
    func onboardingDidFinish(_ controller: OnboardingViewController)
}
