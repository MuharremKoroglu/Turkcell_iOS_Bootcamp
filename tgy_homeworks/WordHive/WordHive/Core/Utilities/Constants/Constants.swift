//
//  Constants.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 4.11.2025.
//

import Foundation

struct Constants {
    
    private static let words: [String] = [
        "future",
        "design",
        "space",
        "swift",
        "nature",
        "ocean",
        "imagine",
        "discover",
        "journey",
        "solution",
        "harmony",
        "balance",
        "energy",
        "inspire",
        "create"
    ]
    
    static var randomWord: String {
        return words.randomElement() ?? "hello"
    }
    
    static let homophoneSourceWords: [String] = [
        "right",
        "see",
        "pause"
    ]
    
}
