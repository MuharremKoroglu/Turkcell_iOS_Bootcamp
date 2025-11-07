//
//  SearchInteractor.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import Foundation

protocol SearchInteractorInputProtocol: AnyObject {
    
}

protocol SearchInteractorOutputProtocol: AnyObject {
    
}

final class SearchInteractor: SearchInteractorInputProtocol {
    
    weak var presenter: SearchInteractorOutputProtocol?
    
}
