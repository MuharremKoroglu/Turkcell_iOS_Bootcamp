//
//  AudioService.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import Foundation
import AVFoundation

protocol AudioServiceProtocol {
    func playAudio(from urlString: String?)
    func stopAudio()
}

final class AudioService: AudioServiceProtocol {
    
    private var player: AVPlayer?
    
    func playAudio(from urlString: String?) {
        
        guard let urlString,
              let url = URL(string: urlString) else {
            return
        }
        
        stopAudio()
        
        player = AVPlayer(url: url)
        player?.play()
        
    }
    
    func stopAudio() {
        player?.pause()
        player = nil
    }
    
}
