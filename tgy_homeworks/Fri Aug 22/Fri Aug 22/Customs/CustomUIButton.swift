//
//  CustomUIButton.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 26.08.2025.
//

import Foundation
import UIKit

final class CustomUIButton : UIButton {
    
    private let buttonTitle: String
    private let buttonColor: UIColor
    private let buttonImage: UIImage?
    private let buttonTitleColor: UIColor?
    private let buttonTitleFont: UIFont?
    private let buttonContentEdgeInsets: UIEdgeInsets?
    
    
    init(
        buttonTitle : String,
        buttonColor : UIColor,
        buttonImage : UIImage? = nil,
        buttonTitleColor : UIColor? = nil,
        buttonTitleFont : UIFont = UIFont.preferredFont(forTextStyle: .headline),
        buttonContentEdgeInsets: UIEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)
    ) {
        
        self.buttonTitle = buttonTitle
        self.buttonColor = buttonColor
        self.buttonImage = buttonImage
        self.buttonTitleColor = buttonTitleColor
        self.buttonTitleFont = buttonTitleFont
        self.buttonContentEdgeInsets = buttonContentEdgeInsets
        
        super.init(frame: .zero)
        
        setUpButton()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension CustomUIButton {
    
    func setUpButton() {
        
        translatesAutoresizingMaskIntoConstraints = false
                
        var config = UIButton.Configuration.filled()

        config.baseBackgroundColor = self.isEnabled ? self.buttonColor : .systemGray4

        config.title = self.buttonTitle
        config.baseForegroundColor = self.buttonTitleColor
        
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = self.buttonTitleFont
            return outgoing
        }

        config.contentInsets = self.buttonContentEdgeInsets != nil
            ? NSDirectionalEdgeInsets(
                top: self.buttonContentEdgeInsets!.top,
                leading: self.buttonContentEdgeInsets!.left,
                bottom: self.buttonContentEdgeInsets!.bottom,
                trailing: self.buttonContentEdgeInsets!.right
            )
            : .zero

        config.cornerStyle = .capsule

        config.image = self.buttonImage
        config.imagePadding = 8
        config.imagePlacement = .trailing
        
        self.configuration = config
        
    }

}
