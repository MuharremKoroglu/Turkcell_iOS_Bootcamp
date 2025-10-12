//
//  TableViewSectionSharedProtocol.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 13.10.2025.
//

import Foundation

protocol TableViewSectionSharedProtocol {
    static var identifier: String { get }
    func configure(with item: Decodable)
}
