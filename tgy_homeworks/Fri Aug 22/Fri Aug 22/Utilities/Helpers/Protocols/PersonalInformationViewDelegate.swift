//
//  PersonalInformationViewDelegate.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import Foundation
import UIKit

protocol PersonalInformationViewDelegate: AnyObject {
    func didTapContinueButton(
        userImage: UIImage?,
        name: String?,
        surname: String?,
        gender: GenderType?,
        dateOfBirth: Date?
    )
}
