//
//  SearchDetailViewController.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import UIKit

protocol SearchDetailViewControllerProtocol: AnyObject {
    
    
}

final class SearchDetailViewController: UIViewController {
    
    var presenter: SearchDetailPresenterProtocol?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBlue

    }


}

extension SearchDetailViewController: SearchDetailViewControllerProtocol {
    
    
}
