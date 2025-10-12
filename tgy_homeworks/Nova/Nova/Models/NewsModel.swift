//
//  NewsModel.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 8.10.2025.
//

import Foundation

struct NewsModel: Decodable, Hashable {
    
    let results: [NewsResultModel]?
    
}

nonisolated struct NewsResultModel: Decodable, Hashable {
    
    let id: Int?
    let title: String?
    let authors: [Author]?
    let url: String?
    let imageURL: String?
    let summary: String?
    let publishedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id, title, authors, url, summary
        case imageURL = "image_url"
        case publishedAt = "published_at"
    }
    
}

struct Author: Decodable, Hashable {
    let name: String
}
