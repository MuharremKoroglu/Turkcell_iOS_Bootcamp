//
//  EmptyStateView.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import UIKit

final class EmptyStateView: UIView {

	private let imageView: UIImageView = {
		let imageView = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.tintColor = .secondaryLabel
        imageView.contentMode = .scaleAspectFit
		return imageView
	}()
	
	private let messageLabel: UILabel = {
		let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
		label.text = "We couldn't find any data."
		label.textColor = .secondaryLabel
		label.textAlignment = .center
		label.numberOfLines = 0
		label.font = .systemFont(ofSize: 16, weight: .regular)
		return label
	}()
	
	override init(frame: CGRect) {
		super.init(frame: frame)
        
		setUpView()
        setUpConstraints()
        
	}
	
	required init?(coder: NSCoder) {
		super.init(coder: coder)
		
	}

}

private extension EmptyStateView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(imageView)
        addSubview(messageLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -16),
            imageView.widthAnchor.constraint(equalToConstant: 36),
            imageView.heightAnchor.constraint(equalToConstant: 36),
            
            messageLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 8),
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            messageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24)
        ])
        
    }
    
}
