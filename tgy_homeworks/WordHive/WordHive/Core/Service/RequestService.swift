//
//  RequestService.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 3.11.2025.
//

import Foundation
import NetworkKit

enum RequestService: Request {
    
    case word(word: String)
    case trends(word: String)
    case homophone(word: String)
    case synonym(word: String)
    case antonyms(word: String)
    
    var baseURL: String {
        switch self {
        case .word:
            "https://api.dictionaryapi.dev"
        case .trends, .homophone, .synonym, .antonyms:
            "https://api.datamuse.com"
        }
    }
    
    var path: String {
        switch self {
        case .word(let word):
            "/api/v2/entries/en/\(word)"
        case .trends, .homophone, .synonym, .antonyms:
            "/words"
        }
    }
    
    var method: NetworkKit.HTTPMethod {
        return .get
    }
    
    var headers: [String : String]? {
        return [
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]
    }
    
    var parameters: [String : Any]? {
        switch self {
        case .word:
            return nil
        case .trends(let word):
            return ["rel_trg": word]
        case .homophone(let word):
            return ["rel_hom": word]
        case .synonym(let word):
            return ["rel_syn": word]
        case .antonyms(let word):
            return ["rel_ant": word]
        }
    }
    
}


