//
//  SearchViewController.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

protocol SearchViewControllerProtocol: AnyObject {
    
}

class SearchViewController: UIViewController {
    
    var presenter: SearchPresenterProtocol?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBlue
        
    }

}

extension SearchViewController: SearchViewControllerProtocol {
    
    //
    
}
