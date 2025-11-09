//
//  SearchDetailEntity.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import Foundation

nonisolated struct MeaningItem: Hashable {
    
    let id: UUID
    let meaning: MeaningModel
    
    init(
        id: UUID = UUID(),
        meaning: MeaningModel
    ) {
        self.id = id
        self.meaning = meaning
    }
        
}

nonisolated struct FilterItem: Hashable {
    
    let speechType: SpeechTypes?
    let isSelected: Bool
    
}
