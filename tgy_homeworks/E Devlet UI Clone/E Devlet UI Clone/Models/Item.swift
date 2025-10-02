//
//  Item.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 30.09.2025.
//

import Foundation

nonisolated struct Item: Decodable, Hashable {
    
    let id: Int
    let title: String
    let subtitle: String
    let image: String
    
}
