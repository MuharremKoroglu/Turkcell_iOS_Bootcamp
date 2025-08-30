//
//  Extensions.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 26.08.2025.
//

import Foundation
import UIKit

extension UIView {
    
    func addSubViews(_ views: UIView...) {
        views.forEach { addSubview($0) }
    }
    
}
