//
//  MissionsModel.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import Foundation

struct MissionsModel: Decodable, Hashable {
    
    let results: [MissionModel]?
    
}

nonisolated struct MissionModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    let imageURL: String?
    let agency: MissionAgencyModel?
    
    enum CodingKeys: String, CodingKey {
        case id, name, agency
        case imageURL = "image_url"
    }
    
}

nonisolated struct MissionAgencyModel: Decodable, Hashable {
    
    let id: Int?
    let url: String?
    let name: String?
    
}
