//
//  CustomUITextField.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import Foundation
import UIKit

final class CustomUITextField : UITextField {
    
    private let textFieldPlaceHolderText: String
    private let textFieldIsSecure: Bool
    private let textFieldBackgroundColor: UIColor
    private let textFieldCornerRadius: CGFloat
    private let textFieldClearButtonMode: UITextField.ViewMode
    
    private let padding = UIEdgeInsets(top: 0, left: 15, bottom: 0, right: 15)
    
    init(
        textFieldPlaceHolderText: String = "",
        textFieldIsSecure: Bool = false,
        textFieldBackgroundColor: UIColor = UIColor.systemGray.withAlphaComponent(0.15),
        textFieldCornerRadius: CGFloat = 20,
        textFieldClearButtonMode: UITextField.ViewMode = .whileEditing
    ) {
        
        self.textFieldPlaceHolderText = textFieldPlaceHolderText
        self.textFieldIsSecure = textFieldIsSecure
        self.textFieldBackgroundColor = textFieldBackgroundColor
        self.textFieldCornerRadius = textFieldCornerRadius
        self.textFieldClearButtonMode = textFieldClearButtonMode
        
        super.init(frame: .zero)
        
        setUpTextField()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
     
}

extension CustomUITextField {
    
    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
}

private extension CustomUITextField {
    
    func setUpTextField() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = self.textFieldBackgroundColor
        clipsToBounds = true
        layer.cornerRadius = self.textFieldCornerRadius
        clearButtonMode = self.textFieldClearButtonMode
        isSecureTextEntry = self.textFieldIsSecure
        autocapitalizationType = .none
        autocorrectionType = .no
        attributedPlaceholder = NSAttributedString(string: self.textFieldPlaceHolderText)
        
    }
    
}


