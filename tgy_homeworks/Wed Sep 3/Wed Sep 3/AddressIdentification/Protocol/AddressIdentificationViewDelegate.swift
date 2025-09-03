//
//  AddressIdentificationViewDelegate.swift
//  Wed Sep 3
//
//  Created by Muharrem Köroğlu on 4.09.2025.
//

import Foundation

protocol AddressIdentificationViewDelegate: AnyObject {
    func didRequestOpenSettings(_ addressIdentificationView: AddressIdentificationView)
}
