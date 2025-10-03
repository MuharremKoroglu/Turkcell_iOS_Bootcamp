//
//  DetailInteractor.swift
//  VIPERMovie
//
//  Created by Assistant on 3.10.2025.
//

import Foundation
import VIPERMovieAPI

protocol DetailInteractorOutputProtocol: AnyObject {
    func provideMovie(_ movie: Movie)
}

protocol DetailInteractorProtocol {
    func loadMovie()
}

final class DetailInteractor: DetailInteractorProtocol {
    private let movie: Movie
    weak var output: DetailInteractorOutputProtocol?
    
    init(movie: Movie) {
        self.movie = movie
    }
    
    func loadMovie() {
        output?.provideMovie(movie)
    }
}


