//
//  DependeciesManager.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 5.11.2025.
//

import Foundation
import NetworkKit

struct DependencyContainerManager {
    
    static let networkService: NetworkServiceProtocol = NetworkService()
    static let layoutManager: CompositionalLayoutManagerProtocol = CompositionalLayoutManager()
    static let audioService: AudioServiceProtocol = AudioService()
    static let recentSearchesService: RecentSearchesServiceProtocol = RecentSearchesService()
    
}
