//
//  HomePresenter.swift
//  VIPERMovie
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import Foundation
import VIPERMovieAPI

extension HomePresenter {
    fileprivate enum Constants {
        
        static let cellTitleHeight: CGFloat = 50
        static let cellPosterImageRatio: CGFloat = 1/2
        static let cellLeftPadding: CGFloat = 16
        static let cellRightPadding: CGFloat = 16
        static let cellInteritemSpacing: CGFloat = 12
        static let cellLineSpacing: CGFloat = 12
        
    }
}

protocol HomePresenterProtocol {
    var numberOfItems: Int { get }
    var cellPadding: Double { get }
    var interitemSpacing: Double { get }
    var lineSpacing: Double { get }
    func load()
    func movie(index: Int) -> Movie?
    func calculateCellHeight(collectionViewWidth: Double) -> (width: Double, height: Double)
    func didSelectItem(at index: Int)
}

final class HomePresenter {
    
    private var movies: [Movie] = []
    
    weak var view: HomeViewControllerProtocol?
    private let interactor: HomeInteractorProtocol
    private let router: HomeRouterProtocol
    
    init(view: HomeViewControllerProtocol?,
         interactor: HomeInteractorProtocol,
         router: HomeRouterProtocol)
    {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    private func fetchMovies() {
        view?.showLoadingView()
        interactor.fetchMovies()
    }
}

extension HomePresenter: HomePresenterProtocol {
    
    var numberOfItems: Int {
        movies.count
    }
    
    var cellPadding: Double {
        Constants.cellLeftPadding
    }
    
    var interitemSpacing: Double {
        Constants.cellInteritemSpacing
    }
    
    var lineSpacing: Double {
        Constants.cellLineSpacing
    }
    
    func load() {
        fetchMovies()
    }
    
    func movie(index: Int) -> VIPERMovieAPI.Movie? {
        movies[index]
    }
    
    func calculateCellHeight(collectionViewWidth: Double) -> (width: Double, height: Double) {
        let totalHorizontalPadding = Constants.cellLeftPadding + Constants.cellRightPadding + Constants.cellInteritemSpacing
        let cellWidth = max(0, (collectionViewWidth - totalHorizontalPadding) / 2)
        let posterImageHeight = cellWidth * Constants.cellPosterImageRatio
        return (width: Double(cellWidth), height: Double(Constants.cellTitleHeight + posterImageHeight))
    }
    
    func didSelectItem(at index: Int) {
        guard movies.indices.contains(index) else { return }
        let selectedMovie = movies[index]
        router.navigateToDetail(with: selectedMovie)
    }
    
    
}

extension HomePresenter: HomeInteractorOutputProtocol {
    
    func handleMovieResult(result: MovieResult) {
        view?.hideLoadingView()
        switch result {
        case .success(let movies):
            self.movies = movies
            view?.reloadData()
        case .failure(let error):
            print(error)
        }
    }
    
}
