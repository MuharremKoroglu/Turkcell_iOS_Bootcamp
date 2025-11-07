//
//  HomePresenter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 3.11.2025.
//

import Foundation

protocol HomePresenterProtocol {
    var view: HomeViewControllerProtocol? { get set }
    var interactor: HomeInteractorInputProtocol? { get set }
    var router: HomeRouterProtocol? { get set }
    
    func viewDidLoad()
    func didTapSearchButton()
    func didTapAudioButton(urlString: String?)
}


final class HomePresenter: HomePresenterProtocol {
    
    weak var view: HomeViewControllerProtocol?
    var interactor: HomeInteractorInputProtocol?
    var router: HomeRouterProtocol?
    
    private let audioService: AudioServiceProtocol
    
    init(audioService: AudioServiceProtocol) {
        self.audioService = audioService
    }
    
    func viewDidLoad() {
        view?.showLoading()
        interactor?.fetchHomeData()
    }
    
    func didTapSearchButton() {
        router?.navigate(to: .search)
    }
    
    func didTapAudioButton(urlString: String?) {
        audioService.playAudio(from: urlString)
    }
    
}

extension HomePresenter: HomeInteractorOutputProtocol {
    
    func didFetchHomeData(
        todaysWord: WordModel,
        trendingWords: [ScoredWordModel],
        confusedWords: [ConfusedWordsModel]
    ) {
        
        view?.hideLoading()

        view?.displayData(
            todaysWord: todaysWord,
            trendingWords: trendingWords,
            confusedWords: confusedWords
        )

    }
    
    func didFetchHomeData(error: any Error) {
        view?.hideLoading()
    }
    
}
