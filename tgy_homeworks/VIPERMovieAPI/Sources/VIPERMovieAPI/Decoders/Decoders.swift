//
//  File.swift
//  VIPERMovieAPI
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import Foundation

public enum Decoders {
    static let dateDecoder: JSONDecoder = {
       let decoder = JSONDecoder()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        decoder.dateDecodingStrategy = .formatted(dateFormatter)
        return decoder
    }()
}
