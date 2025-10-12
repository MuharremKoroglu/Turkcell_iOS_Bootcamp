//
//  ImageLoaderError.swift
//  ImageDownloaderKit
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import Foundation

public enum ImageLoaderError: Error {
    
    case requestFailed(Error)
    case invalidResponse
    case serverError(statusCode: Int)
    case decodingError
    
}
