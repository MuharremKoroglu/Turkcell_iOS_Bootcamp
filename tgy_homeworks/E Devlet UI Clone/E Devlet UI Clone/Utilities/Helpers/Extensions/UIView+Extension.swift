//
//  UIView+Extension.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 1.10.2025.
//

import UIKit

extension UIView {
    
    func addSubViews(_ views: UIView...) {
        views.forEach { addSubview($0) }
    }
    
}
