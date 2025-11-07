//
//  WordModel.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 5.11.2025.
//

import Foundation

nonisolated struct WordModel: Decodable, Hashable {
    
    let word: String?
    let phonetics: [PhoneticModel]
    let meanings: [MeaningModel]
    
}

nonisolated struct PhoneticModel: Decodable, Hashable {
    
    let text: String?
    let audio: String?
    
}

nonisolated struct MeaningModel: Decodable, Hashable {
    
    let partOfSpeech: SpeechTypes?
    let definitions: [DefinitionModel]
    
}

nonisolated struct DefinitionModel: Decodable, Hashable {
    
    let definition: String?
    let example: String?
    
}

nonisolated enum SpeechTypes: String, Decodable, Hashable {
    
    case noun
    case verb
    case adjective
    case adverb
    case interjection
    case unknown
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawValue = try container.decode(String.self)
        self = SpeechTypes(rawValue: rawValue) ?? .unknown
    }
    
    var title: String {
        switch self {
        case .interjection:
            "Interjection"
        default:
            rawValue.capitalized
        }
    }
    
}


