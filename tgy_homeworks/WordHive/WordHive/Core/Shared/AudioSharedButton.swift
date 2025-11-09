//
//  AudioSharedButton.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 8.11.2025.
//

import UIKit

final class AudioSharedButton: UIButton {
    
    let buttonColor: UIColor
    let pointSize: CGFloat
    let target: Any?
    let action: Selector
    
    private let disabledColor: UIColor = .systemGray4
    
    init(
        buttonColor: UIColor,
        pointSize: CGFloat,
        target: Any?,
        action: Selector
    ) {
        self.buttonColor = buttonColor
        self.pointSize = pointSize
        self.target = target
        self.action = action
        super.init(frame: .zero)
        
        configureButton()
        disabled()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureButton() {
        
        translatesAutoresizingMaskIntoConstraints = false
        
        let config = UIImage.SymbolConfiguration(pointSize: pointSize, weight: .medium)
        setImage(UIImage(systemName: "speaker.wave.2.circle.fill", withConfiguration: config), for: .normal)
        
        addTarget(target, action: action, for: .touchUpInside)
        
    }
    
    func enabled() {
        isEnabled = true
        tintColor = buttonColor
    }
    
    func disabled() {
        isEnabled = false
        tintColor = disabledColor
    }
}
