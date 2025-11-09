//
//  HomeViewController.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 3.11.2025.
//

import UIKit

protocol HomeViewControllerProtocol: AnyObject {
    func displayData(
        todaysWord: WordModel,
        trendingWords: [ScoredWordModel],
        confusedWords: [ConfusedWordsModel]
    )
    func displayError(with error: EmptyViewTypes)
    
    func showLoading()
    func hideLoading()
}

final class HomeViewController: BaseViewController {
    
    private let homeView = HomeView(frame: .zero)
    
    var presenter: HomePresenterProtocol?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        setUpDelegates()
        
        presenter?.viewDidLoad()
    }

}

extension HomeViewController: HomeViewControllerProtocol {
    
    func displayData(
        todaysWord: WordModel,
        trendingWords: [ScoredWordModel],
        confusedWords: [ConfusedWordsModel]
    ) {
        
        homeView.configure(
            todaysWord: todaysWord,
            trendingWords: trendingWords,
            confusedWords: confusedWords
        )
        
    }
    
    func displayError(with error: EmptyViewTypes) {
        homeView.isHidden = true
        emptySharedView.show(type: error)
    }
    
    func showLoading() {
        emptySharedView.hide()
        loadingSharedView.startAnimating()
    }
    
    func hideLoading() {
        loadingSharedView.stopAnimating()
        homeView.isHidden = false
    }
    
}

extension HomeViewController: HomeViewDelegate {
    
    func didTapSearchPlaceholderButton() {
        presenter?.didTapSearchPlaceholderButton()
    }
    
    func didTapAudioButton(for word: WordModel) {
        
        let availableAudio = word.phonetics.first(where: {
            $0.audio != nil && !$0.audio!.isEmpty
        })
        
        presenter?.didTapAudioButton(urlString: availableAudio?.audio)
    }
    
    func didTapTodaysWordSection(word: String) {
        presenter?.didTapTodaysWordSection(word: word)
    }

}

private extension HomeViewController {
    
    func setUpController() {
        
        view.backgroundColor = .porcelainWhite
        navigationItem.backButtonTitle = ""
        navigationController?.navigationBar.tintColor = .white
        
        view.addSubViews(
            homeView
        )

    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            homeView.topAnchor.constraint(equalTo: view.topAnchor),
            homeView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            homeView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            homeView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

        ])
        
    }
    
    func setUpDelegates() {
        homeView.delegate = self
    }

}


