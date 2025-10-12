//
//  File.swift
//  NetworkKit
//
//  Created by Muharrem Köroğlu on 8.10.2025.
//

import Foundation

public protocol NetworkServiceProtocol {
    func performRequest<T: Decodable>(request: Request) async throws -> T
}

public class NetworkService: NetworkServiceProtocol {
    
    public init() {}
    
    public func performRequest<T: Decodable>(request: Request) async throws -> T {
        
        guard let baseURL = URL(string: request.baseURL) else {
            throw NetworkError.invalidBaseURL
        }
        
        var components = URLComponents(
            url: baseURL.appending(path: request.path),
            resolvingAgainstBaseURL: true
        )
        
        if let parameters = request.parameters, request.method == .get {
            components?.queryItems = parameters.map { URLQueryItem(name: $0.key, value: "\($0.value)")}
        }
        
        guard let url = components?.url else {
            throw NetworkError.invalidURL
        }
                
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.allHTTPHeaderFields = request.headers
        
        if let parameters = request.parameters, request.method == .post {
            urlRequest.httpBody = try? JSONSerialization.data(withJSONObject: parameters)
        }
        
        let (data, response) : (Data, URLResponse)
        
        do {
            
            (data, response) = try await URLSession.shared.data(for: urlRequest)
            
        } catch {
            throw NetworkError.requestFailed(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(statusCode: httpResponse.statusCode)
        }
        
        do {
            
            let decoder = JSONDecoder()
            let decodedObject = try decoder.decode(T.self, from: data)
            return decodedObject
            
        } catch {
            throw NetworkError.decodingError(error)
        }
        
    }
    
}
