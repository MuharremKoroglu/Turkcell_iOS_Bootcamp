//
//  SectionCollectionViewCellProtocol.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 30.09.2025.
//

import Foundation

nonisolated protocol SectionCollectionViewCellProtocol {
    static var identifier: String { get }
    func configure(with item: Item)
}
