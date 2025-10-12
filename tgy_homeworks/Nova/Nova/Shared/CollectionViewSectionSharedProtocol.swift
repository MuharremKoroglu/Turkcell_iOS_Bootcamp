//
//  CollectionViewSectionSharedProtocol.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import Foundation

protocol CollectionViewSectionSharedProtocol {
    static var identifier: String { get }
    func configure(with item: Decodable)
}
