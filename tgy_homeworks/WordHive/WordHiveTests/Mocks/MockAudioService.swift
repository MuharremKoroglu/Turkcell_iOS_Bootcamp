//
//  MockAudioService.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import Foundation
@testable import WordHive

final class MockAudioService: AudioServiceProtocol {

    var playAudioCallCount = 0
    var stopAudioCallCount = 0
    var lastPlayedURL: String?

    func playAudio(from urlString: String?) {
        playAudioCallCount += 1
        lastPlayedURL = urlString
    }
    
    func stopAudio() {
        stopAudioCallCount += 1
    }

    func reset() {
        playAudioCallCount = 0
        stopAudioCallCount = 0
        lastPlayedURL = nil
    }
}

