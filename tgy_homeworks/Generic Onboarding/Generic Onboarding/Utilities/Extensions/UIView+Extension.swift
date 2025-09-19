//
//  UIView+Extension.swift
//  Generic Onboarding
//
//  Created by Muharrem Köroğlu on 19.09.2025.
//

import UIKit

extension UIView {
    
    func addSubViews(_ views: UIView...) {
        views.forEach { addSubview($0) }
    }
    
}

