//
//  CustomUIStackView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 26.08.2025.
//

import Foundation
import UIKit

final class CustomUIStackView : UIStackView {
    
    private let stackAxis : NSLayoutConstraint.Axis
    private let componentAlignment : UIStackView.Alignment
    private let componentSpacing : CGFloat
    private let componentDistribution : UIStackView.Distribution
    
    init(
        stackAxis : NSLayoutConstraint.Axis,
        componentAlignment : UIStackView.Alignment,
        componentSpacing : CGFloat = 0,
        componentDistribution : UIStackView.Distribution = .equalSpacing
    ) {
        
        self.stackAxis = stackAxis
        self.componentAlignment = componentAlignment
        self.componentSpacing = componentSpacing
        self.componentDistribution = componentDistribution
        
        super.init(frame: .zero)
        
        setUpUIStackView()
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension CustomUIStackView {
    
    func setUpUIStackView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        axis = self.stackAxis
        alignment = self.componentAlignment
        spacing = self.componentSpacing
        distribution = self.componentDistribution
        
    }
    
}
