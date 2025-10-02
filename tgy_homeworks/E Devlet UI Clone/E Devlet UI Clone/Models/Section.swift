//
//  Section.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 30.09.2025.
//

import Foundation

nonisolated struct Section: Decodable, Hashable {
    
    let id: Int
    let type: SectionType
    let title: String
    let subtitle: String
    let items: [Item]
    
}
