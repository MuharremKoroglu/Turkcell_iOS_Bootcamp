//
//  AnimationView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 26.08.2025.
//

import UIKit
import Lottie

final class AnimationSharedView: LottieAnimationView {
    
    let animationName: String
    
    init(animationName: String) {
        self.animationName = animationName
        super.init(frame: .zero)
        setUpSharedAnimationView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension AnimationSharedView {
    
    func setUpSharedAnimationView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        animation = .named(animationName)
        contentMode = .scaleAspectFit
        loopMode = .loop
        play()
        
    }
    
}
