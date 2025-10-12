//
//  File.swift
//  ImageDownloaderKit
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import UIKit

nonisolated(unsafe) private var associatedURLKey: UInt8 = 0

public extension UIImageView {
    
    private var associatedURL: URL? {
        get { return objc_getAssociatedObject(self, &associatedURLKey) as? URL }
        set { objc_setAssociatedObject(self, &associatedURLKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }
    
    func loadImage(
        from url: URL?,
        using loader: ImageDownloaderServiceProtocol = ImageDownloaderService.shared,
        placeholder: UIImage? = nil
    ) {
        
        self.image = placeholder
        self.associatedURL = url
        
        guard let url = url else { return }
        
        Task {
            
            do {
                
                let image = try await loader.downloadImage(from: url)
                
                await MainActor.run {
                    
                    if self.associatedURL == url {
                        self.image = image
                    }
                    
                }
                
            } catch {
                print("Failed to load image from \(url): \(error)")
            }
            
        }
    }
}
