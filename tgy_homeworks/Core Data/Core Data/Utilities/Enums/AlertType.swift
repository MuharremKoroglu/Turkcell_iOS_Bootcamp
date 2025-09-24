//
//  AlertType.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import Foundation

enum AlertType {
    
    case emptyFields
    case savingError
    case fetchingError
    case deletingError
    
    var alertTitle: String {
        
        switch self {
        case .emptyFields:
            "Empty Fields"
        case .savingError:
            "Saving Error"
        case .fetchingError:
            "Fetching Error"
        case .deletingError:
            "Deleting Error"
        }
        
    }
    
    var alertMessage: String {
        
        switch self {
        case .emptyFields:
            "Please fill in all fields."
        case .savingError:
            "An error occurred during data saving."
        case .fetchingError:
            "An error occurred while fetching data."
        case .deletingError:
            "An error occurred while deleting data."
        }
        
    }
    
    var alertButtonTitle: String {
        switch self {
        default:
            "Cancel"
        }
    }
    
    
}
