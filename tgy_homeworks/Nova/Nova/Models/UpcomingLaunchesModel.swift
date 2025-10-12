//
//  UpcomingLaunches.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 10.10.2025.
//

import UIKit

struct UpcomingLaunchesModel: Decodable, Hashable {
    
    let results: [UpcomingLaunchModel]?
    
}

nonisolated struct UpcomingLaunchModel: Decodable, Hashable {
    
    let id: String?
    let url: String?
    let name: String?
    let status: LaunchStatusModel?
    let startDate: String?
    let endDate: String?
    let image: ImageModel?
    let provider: LaunchServiceProviderModel?
    let rocket: LaunchRocketModel?
    let mission: LaunchMissionModel?
    let pad: LaunchPadModel?
    let program: [LaunchProgramModel]?
    let missionPatch: [MissionModel]?
    
    enum CodingKeys: String, CodingKey {
        case id, url, name, status, image, rocket, mission, pad, program
        case startDate = "window_start"
        case endDate = "window_end"
        case provider = "launch_service_provider"
        case missionPatch = "mission_patches"
    }
    
}

nonisolated struct LaunchStatusModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    let abbrev: LaunchStatusAbbrevType?
    let descripton: String?
    
}

nonisolated enum LaunchStatusAbbrevType: String, Decodable {
    
    case inFlight = "In Flight"
    case deployed = "Depoloyed"
    case tbc = "TBC"
    case go = "Go"
    case success = "Success"
    case failure = "Failure"
    case hold = "Hold"
    case partialFailure = "Partial Failure"
    case tbd = "TBD"
    case unknown
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawValue = try container.decode(String.self)
        self = LaunchStatusAbbrevType(rawValue: rawValue) ?? .unknown
    }
    
    var title: String {
        switch self {
        case .unknown:
            "Unknown"
        default:
            self.rawValue
        }
    }
    
    var color: UIColor {
        switch self {
        case .go, .inFlight, .success, .deployed:
            return .systemGreen
        case .tbd, .tbc:
            return .systemOrange
        case .failure, .partialFailure:
            return .systemRed
        case .hold:
            return .systemYellow
        default:
            return .systemGray
        }
    }
        
}

nonisolated struct LaunchServiceProviderModel: Decodable, Hashable {
    
    let id: Int?
    let url: String?
    let name: String?
    let abbrev: String?
    let country: [LaunchServiceProviderCountry]?
    let description: String?
    let administrator: String?
    let foundingYear: Int?
    let launchers: String?
    let spaceCraft: String?
    let logo: ImageModel?
    let totalLaunchCount: Int?
    let successfulLaunchCount: Int?
    let failedLaunchCount: Int?
    let pendingLaunchCount: Int?
    
    enum CodingKeys: String, CodingKey {
        case id, url, name, abbrev, country, description, administrator, launchers, logo
        case foundingYear = "founding_year"
        case spaceCraft = "spacecraft"
        case totalLaunchCount = "total_launch_count"
        case successfulLaunchCount = "successful_launches"
        case failedLaunchCount = "failed_launches"
        case pendingLaunchCount = "pending_launches"
    }
    
}

nonisolated struct LaunchServiceProviderCountry: Decodable, Hashable {
    
    let name: String?
    let code: String?
    
    enum CodingKeys: String, CodingKey {
        case name
        case code = "alpha_3_code"
    }
    
}

nonisolated struct LaunchRocketModel: Decodable, Hashable {
    
    let id: Int?
    let configuration: LaunchRocketConfigurationModel?
    
    enum CodingKeys: String, CodingKey {
        case id, configuration
    }
    
}

nonisolated struct LaunchRocketConfigurationModel: Decodable, Hashable {
    
    let id: Int?
    let url: String?
    let fullName: String?
    let manufacturer: LaunchRocketManufacturerModel?
    let image: ImageModel?
    let minStage: Int?
    let maxStage: Int?
    let lenght: Int?
    let diameter: Int?
    let maidenFlight: String?
    let launchMass: Int?
    let leoCapacity: Int?
    let toThrust: Int?
    let totalLaunchCount: Int?
    let successfulLaunchCount: Int?
    let failedLaunchCount: Int?
    let pendingLaunchCount: Int?
    
    enum CodingKeys: String, CodingKey {
        case id, url, manufacturer, image, lenght, diameter
        case fullName = "full_name"
        case minStage = "min_stage"
        case maxStage = "max_stage"
        case maidenFlight = "maiden_flight"
        case launchMass = "launch_mass"
        case leoCapacity = "leo_capacity"
        case toThrust = "to_thrust"
        case totalLaunchCount = "total_launch_count"
        case successfulLaunchCount = "successful_launches"
        case failedLaunchCount = "failed_launches"
        case pendingLaunchCount = "pending_launches"
    }
    
}

nonisolated struct LaunchRocketManufacturerModel: Decodable, Hashable {
    
    let id: Int?
    let url: String?
    let name: String?
    
}

nonisolated struct LaunchProgramModel: Decodable, Hashable {
    
    let id: Int?
    let url: String?
    let name: String?
    let image: ImageModel?
    let description: String?
    
}

nonisolated struct LaunchMissionModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    let type: String?
    let description: String?
    
}

nonisolated struct LaunchPadModel: Decodable, Hashable {
    
    let id: Int?
    let url: String?
    let name: String?
    let description: String?
    let country: LaunchPadCountryModel?
    let totalLaunch: Int?
    let location: LaunchPadLocationModel?
    
    enum CodingKeys: String, CodingKey {
        case id, url, name, country, location, description
        case totalLaunch = "total_launch_count"
        
    }
    
}

nonisolated struct LaunchPadCountryModel: Decodable, Hashable {
    
    let id: Int?
    let name: String?
    let code: String?
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case code = "alpha_3_code"
    }
}

nonisolated struct LaunchPadLocationModel: Decodable, Hashable {
    
    let id: Int?
    let url: String?
    let name: String?
    
}
