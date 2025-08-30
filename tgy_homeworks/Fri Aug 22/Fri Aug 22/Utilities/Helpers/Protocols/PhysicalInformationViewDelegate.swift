//
//  PhysicalInformationViewDelegate.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import Foundation

protocol PhysicalInformationViewDelegate: AnyObject {
    func didTapContinueButton(
        height: Int?,
        weight: Int?,
        antigenType: AntigenType?,
        rhFactor: RhFactorType?,
        medicalHistory: String?
    )
}
