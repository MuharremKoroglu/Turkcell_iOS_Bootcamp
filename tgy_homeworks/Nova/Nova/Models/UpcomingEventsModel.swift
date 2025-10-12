//
//  EventsModel.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import Foundation

struct UpcomingEventsModel: Decodable, Hashable {
    
    let results: [UpcomingEventModel]?
    
}

nonisolated struct UpcomingEventModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    let image: ImageModel?
    let date: String?
    let type: UpcomingEventTypeModel?
    let location: String?
    
}

nonisolated struct UpcomingEventTypeModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    
}
