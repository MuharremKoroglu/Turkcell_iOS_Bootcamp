//
//  CustomUILabel.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 26.08.2025.
//

import Foundation
import UIKit

final class CustomUILabel : UILabel {
    
    private let labelText: String
    private let labelFont: UIFont?
    private let labelFontWeight: UIFont.Weight?
    private let labelTextColor: UIColor
    private let labelTextAlignment: NSTextAlignment
    private let labelNumberOfLines: Int
    private let labelCornerRadius: CGFloat
    private let labelBackgroundColor: UIColor
    
    init(
        labelText : String = "",
        labelFont : UIFont? = nil,
        labelFontWeight: UIFont.Weight? = nil,
        labelTextColor : UIColor = .label,
        labelTextAlignment : NSTextAlignment = .center,
        labelNumberOfLines : Int = 0,
        labelCornerRadius: CGFloat = 0,
        labelBackgroundColor: UIColor = .clear
    ) {
        
        self.labelText = labelText
        self.labelFont = labelFont
        self.labelFontWeight = labelFontWeight
        self.labelTextColor = labelTextColor
        self.labelTextAlignment = labelTextAlignment
        self.labelNumberOfLines = labelNumberOfLines
        self.labelCornerRadius = labelCornerRadius
        self.labelBackgroundColor = labelBackgroundColor
        
        super.init(frame: .zero)
        
        setUpUILabel()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension CustomUILabel {
    
    func setUpUILabel() {
        
        translatesAutoresizingMaskIntoConstraints = false
        text = self.labelText
        font = self.labelFont
        textColor = self.labelTextColor
        textAlignment = self.labelTextAlignment
        numberOfLines = self.labelNumberOfLines
        adjustsFontForContentSizeCategory = true
        layer.cornerRadius = self.labelCornerRadius
        backgroundColor = self.backgroundColor
        
        
    }
    
}
