//
//  RequestService.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 8.10.2025.
//

import Foundation
import NetworkKit

enum RequestService {
    
    case news(limit: Int)
    case upcomingLaunches(limit: Int)
    case missions(limit: Int)
    case astronauts(limit: Int)
    case upcomingEvents(limit: Int)
    case upcomingLaunch(id: String)
    
}

extension RequestService: Request {
    
    var baseURL: String {
        switch self {
        case .news:
            "https://api.spaceflightnewsapi.net"
        case .upcomingLaunches, .missions, .astronauts, .upcomingEvents, .upcomingLaunch:
            "https://lldev.thespacedevs.com"
        }
    }
    
    var path: String {
        switch self {
        case .news:
            "/v4/articles"
        case .upcomingLaunches:
            "/2.3.0/launches/upcoming"
        case .missions:
            "/2.3.0/mission_patches"
        case .astronauts:
            "/2.3.0/astronauts"
        case .upcomingEvents:
            "/2.3.0/events/upcoming"
        case .upcomingLaunch(let id):
            "/2.3.0/launches/upcoming/\(id)"
        }
    }
    
    var method: NetworkKit.HTTPMethod {
        switch self {
        case .news, .upcomingLaunches, .missions, .astronauts, .upcomingEvents, .upcomingLaunch:
            .get
        }
    }
    
    var headers: [String : String]? {
        switch self {
        case .news, .upcomingLaunches, .missions, .astronauts, .upcomingEvents, .upcomingLaunch:
            [
                "Content-Type": "application/json",
                "Accept": "application/json"
            ]
        }
    }
    
    var parameters: [String : Any]? {
        switch self {
        case .news(let limit), .upcomingLaunches(let limit), .missions(let limit), .astronauts(let limit), .upcomingEvents(let limit):
            [
                "limit": limit
            ]
        case .upcomingLaunch:
            nil
        }
    }
    
}
