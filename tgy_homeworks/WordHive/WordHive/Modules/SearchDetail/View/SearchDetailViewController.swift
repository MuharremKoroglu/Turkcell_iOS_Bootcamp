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

final class SearchDetailViewController: BaseViewController {
    
    private let searchDetailView = SearchDetailView(frame: .zero)
    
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
        searchDetailView.isHidden = true
        emptySharedView.show(type: error)
    }
    
    func showLoading() {
        emptySharedView.hide()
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
            searchDetailView
        )
        
    }
    
        
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            searchDetailView.topAnchor.constraint(equalTo: view.topAnchor),
            searchDetailView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            searchDetailView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            searchDetailView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

        ])
        
        
    }
    
    func setUpDelegates() {
        searchDetailView.delegate = self
    }
        
}

        
