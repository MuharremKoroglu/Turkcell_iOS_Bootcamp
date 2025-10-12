//
//  File.swift
//  NetworkKit
//
//  Created by Muharrem Köroğlu on 8.10.2025.
//

import Foundation

public enum NetworkError: Error {
    
    case invalidBaseURL
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case decodingError(Error)
    case serverError(statusCode: Int)
    
}
