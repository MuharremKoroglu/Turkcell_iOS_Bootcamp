//
//  CustomUITextView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import Foundation
import UIKit

final class CustomUITextView: UITextView {
    
    private let textViewFont: UIFont
    private let textViewTextColor: UIColor
    private let textViewBackgroundColor: UIColor
    private let textViewTextAlignment: NSTextAlignment
    private let textViewIsScrollEnabled: Bool
    private let textViewCornerRadius: CGFloat
    private let textViewContainerInset: UIEdgeInsets
    private let textViewLineFragmentPadding: CGFloat
    
    init(
        textViewFont: UIFont = UIFont.systemFont(ofSize: 15),
        textViewTextColor: UIColor = .label,
        textViewBackgroundColor: UIColor = .systemGray.withAlphaComponent(0.15),
        textViewTextAlignment: NSTextAlignment = .left,
        textViewIsScrollEnabled: Bool = true,
        textViewCornerRadius: CGFloat = 20,
        textViewContainerInset: UIEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20),
        textViewLineFragmentPadding: CGFloat = 0
    ) {
        
        self.textViewFont = textViewFont
        self.textViewTextColor = textViewTextColor
        self.textViewBackgroundColor = textViewBackgroundColor
        self.textViewTextAlignment = textViewTextAlignment
        self.textViewIsScrollEnabled = textViewIsScrollEnabled
        self.textViewCornerRadius = textViewCornerRadius
        self.textViewContainerInset = textViewContainerInset
        self.textViewLineFragmentPadding = textViewLineFragmentPadding
        
        super.init(frame: .zero, textContainer: nil)
        
        setUpTextView()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension CustomUITextView {
    
    func setUpTextView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        font = self.textViewFont
        textColor = self.textViewTextColor
        backgroundColor = self.textViewBackgroundColor
        textAlignment = textViewTextAlignment
        isScrollEnabled = self.textViewIsScrollEnabled
        layer.cornerRadius = self.textViewCornerRadius
        textContainerInset = self.textViewContainerInset
        textContainer.lineFragmentPadding = self.textViewLineFragmentPadding
        
    }
    
}
