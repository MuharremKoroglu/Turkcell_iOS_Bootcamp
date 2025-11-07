//
//  CollectionViewSectionSharedProtocol.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import Foundation

protocol CollectionViewSectionSharedProtocol {
    static var identifier: String { get }
    func configure(with item: Any)
}
