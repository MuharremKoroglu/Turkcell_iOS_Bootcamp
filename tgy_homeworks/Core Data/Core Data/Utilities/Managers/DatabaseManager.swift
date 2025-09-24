//
//  DatabaseManager.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import Foundation
import CoreData
import UIKit

final class DatabaseManager {
    
    private var context: NSManagedObjectContext {
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            fatalError("AppDelegate could not be reached.")
        }
        
        return appDelegate.persistentContainer.viewContext
        
    }
    
    func create(
        food: FoodModel,
        completion: @escaping (Result<Void, Error>) -> Void
    ) {
        
        let newFood = Foods(context: context)
        newFood.foodID = food.foodID
        newFood.foodImage = food.foodImage
        newFood.foodName = food.foodName
        
        do {
            
            try context.save()
            completion(.success(()))
            
        } catch {
            
            completion(.failure(DatabaseErrorType.failedToSaveData))
            
        }
        
    }
    
    func read() -> Result<[FoodModel], Error> {
        
        let fetchRequest: NSFetchRequest<Foods> = Foods.fetchRequest()
        
        do {
            
            let foodsFromDatabase = try context.fetch(fetchRequest)
            
            let foodModels = foodsFromDatabase.compactMap { food -> FoodModel? in
                
                guard let foodID = food.foodID,
                      let foodImage = food.foodImage,
                      let foodName = food.foodName else {
                    return nil
                }
                
                return FoodModel(foodID: foodID, foodImage: foodImage, foodName: foodName)
                
            }
            
            return .success(foodModels)
            
        } catch {
            
            return .failure(DatabaseErrorType.failedToFetchData)
            
        }
        
    }
    
    func delete(
        food: FoodModel,
        completion: @escaping (Result<Void, Error>) -> Void
    ) {
        
        let fetchRequest: NSFetchRequest<Foods> = Foods.fetchRequest()
        
        fetchRequest.predicate = NSPredicate(format: "foodID == %@", food.foodID as CVarArg)
        
        do {
            
            let items = try context.fetch(fetchRequest)
            
            if let itemToDelete = items.first {
                
                context.delete(itemToDelete)
                try context.save()
                completion(.success(()))
                
            }
            
        } catch {
            
            completion(.failure(DatabaseErrorType.failedToDeleteData))
            
        }
        
    }
    
}
