//
//  DatabaseError.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import Foundation

enum DatabaseErrorType: Error {
    
    case failedToSaveData
    case failedToFetchData
    case failedToDeleteData
    
}
