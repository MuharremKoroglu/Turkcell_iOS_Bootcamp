//
//  HomeInteractor.swift
//  VIPERMovie
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import Foundation
import VIPERMovieAPI

typealias MovieResult = Result<[Movie], Error>

protocol HomeInteractorOutputProtocol: AnyObject {
    func handleMovieResult(result: MovieResult)
}

protocol HomeInteractorProtocol {
    func fetchMovies()
}

final class HomeInteractor {
    
    private let service: VIPERMovieServiceProtocol
    weak var output: HomeInteractorOutputProtocol?
    
    init(service: VIPERMovieServiceProtocol = VIPERMovieService())
    {
        self.service = service
    }
    
}

extension HomeInteractor: HomeInteractorProtocol {
    
    func fetchMovies() {
        service.fetchPopularMovies { [weak self] result in
            guard let self else { return }
            self.output?.handleMovieResult(result: result)
        }
    }
    
}
