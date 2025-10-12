//
//  LaunchView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 6.10.2025.
//

import UIKit

final class LaunchView: UIView {
    
    private let background = BackgroundSharedImageView(frame: .zero)
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(resource: .whiteLogo)
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .white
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
        
        addSubViews(
            background,
            logoImageView
        )
        
    }
    
    func setUpConstraints() {
                
        NSLayoutConstraint.activate([
            
            background.topAnchor.constraint(equalTo: topAnchor),
            background.leadingAnchor.constraint(equalTo: leadingAnchor),
            background.trailingAnchor.constraint(equalTo: trailingAnchor),
            background.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            logoImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            logoImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            logoImageView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.45),
            logoImageView.heightAnchor.constraint(equalTo: widthAnchor, multiplier: 0.25),
            
        ])
        
    }
    
}
