//
//  File.swift
//  VIPERMovieAPI
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import Foundation
import Alamofire

public protocol VIPERMovieServiceProtocol {
    func fetchPopularMovies(completion: @escaping @Sendable (Result<[Movie], Error>) -> Void)
}

public class VIPERMovieService: VIPERMovieServiceProtocol {
    
    public init() { }
    
    public func fetchPopularMovies(completion: @escaping @Sendable (Result<[Movie], Error>) -> Void) {
        
        let urlString = "https://api.themoviedb.org/3/movie/popular?language=en-US&api_key=ca778a79ee00b9032923844aaa169890"
        
        AF.request(urlString).responseData { response in
            
            switch response.result {
                
            case .success(let data):
                
                let decoder = Decoders.dateDecoder
                
                do {
                    let response = try decoder.decode(MovieResponse.self, from: data)
                    completion(.success(response.results))
                } catch {
                    print("Data not decoded: \(error)")
                }
            case .failure(let error):
                print(error)
            }
        }
    }
}

