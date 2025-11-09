//
//  SearchViewController.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

protocol SearchViewControllerProtocol: AnyObject {
    func displayRecentSearches(_ searches: [String])
}

final class SearchViewController: UIViewController {
    
    private let searchView = SearchView(frame: .zero)
    
    var presenter: SearchPresenterProtocol?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        setUpDelegates()
        
        presenter?.viewDidLoad()
    }

}

extension SearchViewController: SearchViewControllerProtocol {
    
    func displayRecentSearches(_ searches: [String]) {
        searchView.configure(with: searches)
    }
    
}

extension SearchViewController: SearchViewDelegate {
    
    func didTapSearchButton(word: String) {
        presenter?.didTapSearchButton(word: word)
    }
    
    func didTapRecentSearchCell(word: String) {
        presenter?.didTapRecentSearchCell(word: word)
    }

}

private extension SearchViewController {
    
    func setUpController() {
        
        navigationItem.backButtonTitle = ""
        navigationController?.navigationBar.tintColor = .white
        
        view.addSubViews(
            searchView
        )

    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            searchView.topAnchor.constraint(equalTo: view.topAnchor),
            searchView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            searchView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            searchView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

        ])
        
    }
    
    func setUpDelegates() {
        
        searchView.delegate = self
        
    }
    
}
