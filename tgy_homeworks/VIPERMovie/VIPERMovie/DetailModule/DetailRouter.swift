//
//  DetailRouter.swift
//  VIPERMovie
//
//  Created by Assistant on 3.10.2025.
//

import UIKit
import VIPERMovieAPI

protocol DetailRouterProtocol: AnyObject {}

final class DetailRouter: DetailRouterProtocol {
    
    static func createModule(with movie: Movie) -> UIViewController {
        let view = DetailViewController()
        let interactor = DetailInteractor(movie: movie)
        let presenter = DetailPresenter(view: view, interactor: interactor)
        view.presenter = presenter
        interactor.output = presenter
        return view
    }
}


