//
//  EmptyTicketsComponentView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import UIKit

final class EmptyTicketsComponentView: UIView {

    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "ticket")
        imageView.tintColor = .accent
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let messageLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Your ticket collection is empty. Time to plan your first trip!"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .accent
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let contentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 12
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

private extension EmptyTicketsComponentView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .customTurqoise.withAlphaComponent(0.15)
        layer.cornerRadius = 16
        layer.borderColor = UIColor.customTurqoise.cgColor
        layer.borderWidth = 1
        
        addSubview(contentStackView)
        
        contentStackView.addArrangedSubview(iconImageView)
        contentStackView.addArrangedSubview(messageLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentStackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            messageLabel.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.75),
            
            iconImageView.widthAnchor.constraint(equalToConstant: 64),
            iconImageView.heightAnchor.constraint(equalToConstant: 64)
            
        ])
        
    }
}
