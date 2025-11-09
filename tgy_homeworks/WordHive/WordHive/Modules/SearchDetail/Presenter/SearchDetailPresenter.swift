//
//  SearchDetailPresenter.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import Foundation

protocol SearchDetailPresenterProtocol: AnyObject {
    var view: SearchDetailViewControllerProtocol? { get set }
    var interactor: SearchDetailInteractorInputProtocol? { get set }
    var router: SearchDetailRouterProtocol? { get set }
    
    func viewWillAppear()
    func didTapAudioButton(urlString: String?)
}

final class SearchDetailPresenter: SearchDetailPresenterProtocol {
    
    weak var view: SearchDetailViewControllerProtocol?
    var interactor: SearchDetailInteractorInputProtocol?
    var router: SearchDetailRouterProtocol?
    
    private let initialWord: String
    private let audioService: AudioServiceProtocol
    
    init(
        initialWord: String,
        audioService: AudioServiceProtocol
    ) {
        self.initialWord = initialWord
        self.audioService = audioService
    }
    
    func viewWillAppear() {
        view?.showLoading()
        interactor?.fetchSearchDetailData(with: initialWord)
    }
    
    func didTapAudioButton(urlString: String?) {
        audioService.playAudio(from: urlString)
    }
    
}

extension SearchDetailPresenter: SearchDetailInteractorOutputProtocol {
    
    func didFetchSearchDetailData(
        word: WordModel,
        synonyms: [ScoredWordModel],
        antonyms: [ScoredWordModel]
    ) {
        
        view?.hideLoading()
        
        view?.displaySearchDetailData(
            word: word,
            synonyms: synonyms,
            antonyms: antonyms
        )
        
    }
    
    func didFetchSearcDetailData(with error: EmptyViewTypes) {
        view?.hideLoading()
        view?.displayError(with: error)
    }
    
}
