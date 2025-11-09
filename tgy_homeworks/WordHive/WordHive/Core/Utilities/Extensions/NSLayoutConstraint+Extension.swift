//
//  NSLayoutConstraint+Extension.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 9.11.2025.
//

import UIKit

extension NSLayoutConstraint {
    
    func withPriority(_ priority: UILayoutPriority) -> NSLayoutConstraint {
        self.priority = priority
        return self
    }
    
}
