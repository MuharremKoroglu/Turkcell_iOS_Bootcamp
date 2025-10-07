//
//  LaunchView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 6.10.2025.
//

import UIKit

final class LaunchView: UIView {
    
    private let backgroundGradientLayer = BackgroundSharedGradientLayer()
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "aqi.medium")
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
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        backgroundGradientLayer.frame = bounds
    }
    
}

private extension LaunchView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        
        layer.insertSublayer(backgroundGradientLayer, at: 0)
        
        addSubview(logoImageView)
        
    }
    
    func setUpConstraints() {
                
        NSLayoutConstraint.activate([
            
            logoImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            logoImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
//            logoImageView.leadingAnchor.constraint(equalTo: backgroundImageView.leadingAnchor, constant: 16),
//            logoImageView.trailingAnchor.constraint(equalTo: backgroundImageView.trailingAnchor, constant: -16),
            
            logoImageView.heightAnchor.constraint(equalToConstant: 56),
            logoImageView.widthAnchor.constraint(equalToConstant: 56),
            
        ])
        
    }
    
}
