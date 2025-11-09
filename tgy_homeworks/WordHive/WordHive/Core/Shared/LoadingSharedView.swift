//
//  LoadingSharedView.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

final class LoadingSharedView: UIView {

    private let backgroundVisualEffectView: UIVisualEffectView = {
        let blurEffect = UIBlurEffect(style: .systemMaterialDark)
        let view = UIVisualEffectView(effect: blurEffect)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.color = .softHoney
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

extension LoadingSharedView {
    
    func startAnimating() {
        
        DispatchQueue.main.async {
            self.activityIndicator.startAnimating()
            self.isHidden = false
            
            UIView.animate(withDuration: 0.25) {
                self.alpha = 1
            }
        }
        
    }
    
    func stopAnimating() {
        
        DispatchQueue.main.async {
            UIView.animate(withDuration: 0.25, animations: {
                self.alpha = 0
            }) { _ in
                self.activityIndicator.stopAnimating()
                self.isHidden = true
            }
        }
        
    }
    
}

private extension LoadingSharedView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .black.withAlphaComponent(0.05)
        isHidden = true
        alpha = 0
        
        addSubview(backgroundVisualEffectView)
        backgroundVisualEffectView.contentView.addSubview(activityIndicator)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            backgroundVisualEffectView.topAnchor.constraint(equalTo: topAnchor),
            backgroundVisualEffectView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundVisualEffectView.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundVisualEffectView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor)

        ])
        
    }
}
