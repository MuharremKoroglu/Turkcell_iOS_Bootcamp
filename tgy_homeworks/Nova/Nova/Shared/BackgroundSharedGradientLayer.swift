//
//  BackgroundSharedGradientLayer.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 7.10.2025.
//

import UIKit

final class BackgroundSharedGradientLayer: CAGradientLayer {
    
    override init() {
        super.init()
        setUpGradientLayer()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setUpGradientLayer() {
        
        colors = [
            UIColor.deepSpaceBlue.cgColor,
            UIColor.cosmicBlue.cgColor
        ]
        
        startPoint = CGPoint(x: 0, y: 0)
        endPoint = CGPoint(x: 1, y: 1)
        
    }
    
}
