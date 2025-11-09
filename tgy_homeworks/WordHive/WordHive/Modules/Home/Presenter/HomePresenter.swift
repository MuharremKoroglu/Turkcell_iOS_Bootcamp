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
    func didTapSearchPlaceholderButton()
    func didTapAudioButton(urlString: String?)
    func didTapTodaysWordSection(word: String)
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
    
    func didTapSearchPlaceholderButton() {
        router?.navigate(to: .search)
    }
    
    func didTapAudioButton(urlString: String?) {
        audioService.playAudio(from: urlString)
    }
    
    func didTapTodaysWordSection(word: String) {
        router?.navigate(to: .searchDetail(word: word))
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
    
    func didFetchHomeData(error: EmptyViewTypes) {
        view?.hideLoading()
        view?.displayError(with: error)
    }
    
}
