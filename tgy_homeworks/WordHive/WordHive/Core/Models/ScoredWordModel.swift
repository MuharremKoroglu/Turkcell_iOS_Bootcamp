//
//  ScoredWordModel.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 5.11.2025.
//

import Foundation

nonisolated struct ScoredWordModel: Decodable, Hashable {
    
    let word: String?
    let score: Int?
    
}
