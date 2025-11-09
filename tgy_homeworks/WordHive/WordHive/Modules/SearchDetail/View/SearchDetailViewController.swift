//
//  SearchDetailViewController.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import UIKit

protocol SearchDetailViewControllerProtocol: AnyObject {
    func displaySearchDetailData(
        word: WordModel,
        synonyms: [ScoredWordModel],
        antonyms: [ScoredWordModel]
    )
    func displayError(with error: EmptyViewTypes)
    
    func showLoading()
    func hideLoading()
}

final class SearchDetailViewController: UIViewController {
    
    private let searchDetailView = SearchDetailView(frame: .zero)
    
    private let loadingSharedView = LoadingSharedView(frame: .zero)
    
    private let emptySharedView = EmptySharedView(frame: .zero)
    
    var presenter: SearchDetailPresenterProtocol?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        setUpDelegates()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        presenter?.viewWillAppear()
    }


}

extension SearchDetailViewController: SearchDetailViewControllerProtocol {

    func displaySearchDetailData(
        word: WordModel,
        synonyms: [ScoredWordModel],
        antonyms: [ScoredWordModel]
    ) {
        
        searchDetailView.configure(
            searchedWord: word,
            synonyms: synonyms,
            antonyms: antonyms
        )
        
    }
    
    func displayError(with error: EmptyViewTypes) {
        emptySharedView.show(type: error)
    }
    
    func showLoading() {
        loadingSharedView.startAnimating()
    }
    
    func hideLoading() {
        loadingSharedView.stopAnimating()
        searchDetailView.isHidden = false
    }

}

extension SearchDetailViewController: SearchDetailDelegate {
    
    func didTappedAudioButton(for word: WordModel) {
        
        let availableAudio = word.phonetics.first(where: {
            $0.audio != nil && !$0.audio!.isEmpty
        })
        
        presenter?.didTapAudioButton(urlString: availableAudio?.audio)
    }
    
}

private extension SearchDetailViewController {
    
    func setUpController() {
        
        view.backgroundColor = .porcelainWhite
        
        view.addSubViews(
            searchDetailView,
            loadingSharedView,
            emptySharedView
        )
        
    }
    
        
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            searchDetailView.topAnchor.constraint(equalTo: view.topAnchor),
            searchDetailView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            searchDetailView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            searchDetailView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            loadingSharedView.topAnchor.constraint(equalTo: view.topAnchor),
            loadingSharedView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingSharedView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingSharedView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            emptySharedView.topAnchor.constraint(equalTo: view.topAnchor),
            emptySharedView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptySharedView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptySharedView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

        ])
        
        
    }
    
    func setUpDelegates() {
        searchDetailView.delegate = self
    }
        
}

        
