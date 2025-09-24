//
//  AlertManager.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import UIKit

final class AlertManager {
    
    static let shared = AlertManager()
    
    private init () {}
    
    func presentAlert(on vc: UIViewController, type: AlertType, completion: (() -> Void)? = nil) {
        
        let alertController = UIAlertController(
            title: type.alertTitle,
            message: type.alertMessage,
            preferredStyle: .alert
        )
        
        let cancelButton = UIAlertAction(title: type.alertButtonTitle, style: .cancel) { _ in
            completion?()
        }
        
        alertController.addAction(cancelButton)
        
        DispatchQueue.main.async {
            vc.present(alertController, animated: true)
        }
        
    }
    
}
