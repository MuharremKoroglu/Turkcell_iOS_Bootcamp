//
//  DetailPresenter.swift
//  VIPERMovie
//
//  Created by Assistant on 3.10.2025.
//

import Foundation
import VIPERMovieAPI

protocol DetailPresenterProtocol {
    func viewDidLoad()
}

final class DetailPresenter {
    weak var view: DetailViewControllerProtocol?
    private let interactor: DetailInteractorProtocol
    
    init(view: DetailViewControllerProtocol?, interactor: DetailInteractorProtocol) {
        self.view = view
        self.interactor = interactor
    }
}

extension DetailPresenter: DetailPresenterProtocol {
    func viewDidLoad() {
        interactor.loadMovie()
    }
}

extension DetailPresenter: DetailInteractorOutputProtocol {
    func provideMovie(_ movie: Movie) {
        view?.display(movie: movie)
    }
}


