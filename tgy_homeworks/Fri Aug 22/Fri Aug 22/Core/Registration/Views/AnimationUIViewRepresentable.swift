//
//  LottieView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 30.08.2025.
//

import SwiftUI
import Lottie

struct AnimationUIViewRepresentable: UIViewRepresentable {
    
    let animationName: String
    let loopMode: LottieLoopMode
    
    init(animationName: String, loopMode: LottieLoopMode = .playOnce) {
        self.animationName = animationName
        self.loopMode = loopMode
    }
    
    func makeUIView(context: Context) -> LottieAnimationView {
        let animationView = LottieAnimationView(name: animationName)
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = loopMode
        animationView.play()
        return animationView
    }
    
    func updateUIView(_ uiView: LottieAnimationView, context: Context) {
        //
    }
}
