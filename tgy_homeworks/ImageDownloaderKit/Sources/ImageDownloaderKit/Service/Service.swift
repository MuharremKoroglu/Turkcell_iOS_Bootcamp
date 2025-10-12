//
//  File.swift
//  ImageDownloaderKit
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import UIKit

public protocol ImageDownloaderServiceProtocol {
    func downloadImage(from url: URL) async throws -> UIImage
}

public actor ImageDownloaderService: ImageDownloaderServiceProtocol {
    
    public static let shared = ImageDownloaderService()
    
    private let cache = NSCache<NSURL, UIImage>()
    
    public init () {}
    
    public func downloadImage(from url: URL) async throws -> UIImage {
        
        if let cachedImage = cache.object(forKey: url as NSURL) {
            return cachedImage
        }
        
        let (data, response): (Data, URLResponse)
        
        do {
            
            (data, response) = try await URLSession.shared.data(from: url)
            
        } catch {
            throw ImageLoaderError.requestFailed(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw ImageLoaderError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw ImageLoaderError.serverError(statusCode: httpResponse.statusCode)
        }
        
        guard let image = UIImage(data: data) else {
            throw ImageLoaderError.decodingError
        }
        
        cache.setObject(image, forKey: url as NSURL)
        
        return image
        
    }
    
}
