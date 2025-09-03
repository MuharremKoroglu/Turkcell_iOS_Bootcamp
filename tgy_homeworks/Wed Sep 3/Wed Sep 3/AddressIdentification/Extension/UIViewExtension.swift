//
//  UIViewExtensipn.swift
//  Wed Sep 3
//
//  Created by Muharrem Köroğlu on 4.09.2025.
//

import Foundation
import UIKit

extension UIView {
    
    func addSubViews(_ views: UIView...) {
        views.forEach { addSubview($0) }
    }
    
}
