//
//  LaunchViewController.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 9.11.2025.
//

import UIKit

protocol LaunchViewControllerProtocol: AnyObject {
    func navigateToNextScreen()
}

final class LaunchViewController: UIViewController {
    
    var presenter: LaunchPresenterProtocol?
    
    private let logoImageView : UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(resource: .wordHiveLogo)
        imageView.contentMode = .scaleAspectFit
        imageView.accessibilityIdentifier = "LaunchLogoImageView"
        imageView.isAccessibilityElement = true
        imageView.accessibilityLabel = "Word Hive Logo"
        return imageView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        
        presenter?.viewDidLoad()

    }

}

extension LaunchViewController: LaunchViewControllerProtocol {
    
    func navigateToNextScreen() {
        presenter?.navigateToNextScreen()
    }
    
}

private extension LaunchViewController {
    
    func setUpController() {
        
        view.backgroundColor = .white
        
        view.addSubview(logoImageView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            logoImageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.75)
            
        ])
        
    }
    
}
