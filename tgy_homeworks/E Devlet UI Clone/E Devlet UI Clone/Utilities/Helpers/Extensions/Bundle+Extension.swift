//
//  Bundle+Extension.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 30.09.2025.
//

import Foundation

extension Bundle {
    
    func decodeLocalJSONFile<T: Decodable>(_ type: T.Type, from file: String) -> T {
        
        guard let path = self.path(forResource: file, ofType: "json") else {
            fatalError("Failed to locate \(file) in Bundle")
        }
        
        guard let data = try? Data(contentsOf: URL(filePath: path)) else {
            fatalError("Failed to load \(file) from Bundle")
        }
        
        guard let decodedData = try? JSONDecoder().decode(T.self, from: data) else {
            fatalError("Failed to decode \(file) from bundle")
        }
        
        return decodedData
        
    }
    
}
