//
//  AstronoutsModel.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import Foundation

struct AstronautsModel: Decodable, Hashable {
    
    let results: [AstronautModel]?
    
}

nonisolated struct AstronautModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    let image: ImageModel?
    let nationality: [AstronautNationalityModel]?
}

nonisolated struct AstronautNationalityModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    
}
