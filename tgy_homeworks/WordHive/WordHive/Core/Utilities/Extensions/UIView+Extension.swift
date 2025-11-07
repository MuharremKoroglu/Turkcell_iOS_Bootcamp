//
//  UIView+Extension.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

extension UIView {
    
    func addSubViews(_ views: UIView...) {
        views.forEach { addSubview($0) }
    }
    
}

