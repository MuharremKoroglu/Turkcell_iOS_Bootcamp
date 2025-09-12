//
//  LaunchView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 10.09.2025.
//

import UIKit

class LaunchView: UIView {
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(resource: .appLogoNobg)
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension LaunchView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white
        
        addSubViews(
            logoImageView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            logoImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            logoImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            logoImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            logoImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
            
        ])
        
    }
    
}
