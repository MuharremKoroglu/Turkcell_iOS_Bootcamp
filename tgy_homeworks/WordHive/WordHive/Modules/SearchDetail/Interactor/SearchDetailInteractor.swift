//
//  SearchDetailInteractor.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import Foundation

protocol SearchDetailInteractorInputProtocol: AnyObject {
    
    
}

protocol SearchDetailInteractorOutputProtocol: AnyObject {
    
    
}

final class SearchDetailInteractor: SearchDetailInteractorInputProtocol {
    
    weak var presenter: SearchDetailInteractorOutputProtocol?
    
    
}
