//
//  cardView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit

final class CardSharedView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .stellarNavy.withAlphaComponent(0.85)
        layer.cornerRadius = 12
        layer.borderWidth = 1.5
        layer.borderColor = UIColor.starGlow.withAlphaComponent(0.4).cgColor
        layer.shadowColor = UIColor.nebulaViolet.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowRadius = 20
        layer.shadowOffset = CGSize(width: 0, height: 6)
        
    }
    
}
