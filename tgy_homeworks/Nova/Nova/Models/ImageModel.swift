//
//  LaunchImage.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import Foundation

nonisolated struct ImageModel: Decodable, Hashable {
    
    let id: Int?
    let imageURL: String?
    let thumbnailURL: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case imageURL = "image_url"
        case thumbnailURL = "thumbnail_url"
    }
    
}
