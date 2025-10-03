//
//  File.swift
//  VIPERMovieAPI
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import Foundation

struct MovieResponse: Decodable {
    
    let results: [Movie]
    
    private enum RootCodingKeys: String, CodingKey {
        case results
    }
    
    enum CodingKeys: CodingKey {
        case results
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: RootCodingKeys.self)
        self.results = try container.decode([Movie].self, forKey: .results)
    }
}
