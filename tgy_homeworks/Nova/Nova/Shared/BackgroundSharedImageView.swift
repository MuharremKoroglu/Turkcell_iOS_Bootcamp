//
//  BackgroundSharedView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit

final class BackgroundSharedImageView: UIImageView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpImageView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setUpImageView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        image = UIImage(resource: .background)
        contentMode = .scaleAspectFill
        
    }
    
}
