//
//  LoadingSharedView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 13.10.2025.
//

import UIKit

final class LoadingSharedView: UIView {
    
    private let backgroundVisualEffectView: UIVisualEffectView = {
        let blurEffect = UIBlurEffect(style: .systemThickMaterialDark)
        let view = UIVisualEffectView(effect: blurEffect)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 16
        view.layer.masksToBounds = true
        return view
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.color = .white
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    private let loadingLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .systemGray4
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [activityIndicator, loadingLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 16
        return stackView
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
    
    func startAnimating(with text: String = "Loading") {
        
        DispatchQueue.main.async {
            self.loadingLabel.text = text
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
        backgroundColor = .black.withAlphaComponent(0.3)
        isHidden = true
        alpha = 0
        
        addSubview(backgroundVisualEffectView)
        backgroundVisualEffectView.contentView.addSubview(mainStackView)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            backgroundVisualEffectView.centerXAnchor.constraint(equalTo: centerXAnchor),
            backgroundVisualEffectView.centerYAnchor.constraint(equalTo: centerYAnchor),
            backgroundVisualEffectView.widthAnchor.constraint(equalToConstant: 140),
            backgroundVisualEffectView.heightAnchor.constraint(equalToConstant: 140),
            
            mainStackView.centerXAnchor.constraint(equalTo: backgroundVisualEffectView.centerXAnchor),
            mainStackView.centerYAnchor.constraint(equalTo: backgroundVisualEffectView.centerYAnchor)
        ])
        
    }
}
