//
//  ContactInformationViewDelegate.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import Foundation

protocol ContactInformationViewDelegate: AnyObject {
    func didTapContinueButton(
        phoneNumber: String?,
        email: String?,
        homeAddress: String?
    )
}
