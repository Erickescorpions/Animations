//
//  LoaderView.swift
//  Animaciones
//
//  Created by Erick :) Vazquez on 26/11/25.
//

import UIKit
import Lottie

class LoaderView: UIView {

    var animationView: LottieAnimationView!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }
    
    private func commonInit() {
        animationView = LottieAnimationView()
        animationView.frame = CGRect(x: 0, y: 0, width: 400, height: 400)
        animationView.center = self.center
        animationView.contentMode = .scaleAspectFill
        self.addSubview(animationView)
        animationView.translatesAutoresizingMaskIntoConstraints = false
        animationView.loopMode = .loop
        
        NSLayoutConstraint.activate([
            animationView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            animationView.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            animationView.widthAnchor.constraint(equalToConstant: 200),
            animationView.heightAnchor.constraint(equalToConstant: 200)
        ])
    }
    
    func playAnimation(named animationName: String) {
        let animation = LottieAnimation.named(animationName)
        animationView.animation = animation
        
        animationView.play()
    }

}
