//
//  UITextField+Extension.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 11.09.2025.
//

import UIKit

extension UITextField {
    
    func setIcon(
        icon: UIImage?,
        iconTintColor: UIColor = .accent,
        iconPosition: TextFieldIconPositionType,
        iconViewMode: UITextField.ViewMode = .always,
        padding: Int = 8,
        iconSize: CGSize = .init(width: 20, height: 20)
    ) {
        
        let containerView = UIView(
            frame: CGRect(
                x: 0,
                y: 0,
                width: iconSize.width + CGFloat(padding),
                height: iconSize.height
            )
        )
        
        let iconView = UIImageView(
            frame: CGRect(
                x: CGFloat(padding),
                y: 0,
                width: iconSize.width,
                height: iconSize.height
            )
        )
        
        iconView.image = icon
        iconView.tintColor = iconTintColor
        
        containerView.addSubview(iconView)
        
        if iconPosition == .left {
            
            leftView = containerView
            leftViewMode = iconViewMode
            
        } else {
            
            rightView = containerView
            rightViewMode = iconViewMode
            
        }
        
    }
    
}
