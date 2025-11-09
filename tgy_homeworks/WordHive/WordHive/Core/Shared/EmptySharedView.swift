//
//  EmptySharedView.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 9.11.2025.
//

import UIKit

final class EmptySharedView: UIView {

    private let emptyStateImageView: UIImageView = {
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 64, weight: .bold)
        let iconImage = UIImage(systemName: "magnifyingglass", withConfiguration: iconConfig)
        
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = iconImage
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .darkGray
        
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        label.textColor = .systemGray
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [emptyStateImageView, titleLabel, descriptionLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 20
        stackView.setCustomSpacing(12, after: titleLabel)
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

extension EmptySharedView {
    
    func show(type: EmptyViewTypes) {
        DispatchQueue.main.async {
            self.titleLabel.text = type.title
            self.descriptionLabel.text = type.description
            self.isHidden = false
            
            UIView.animate(withDuration: 0.25) {
                self.alpha = 1
            }
        }
    }
    
    func hide() {
        DispatchQueue.main.async {
            UIView.animate(withDuration: 0.25, animations: {
                self.alpha = 0
            }) { _ in
                self.isHidden = true
            }
        }
    }
    
}

private extension EmptySharedView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        alpha = 0
        isHidden = true
        
        addSubview(mainStackView)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            emptyStateImageView.heightAnchor.constraint(equalToConstant: 160),
            emptyStateImageView.widthAnchor.constraint(equalToConstant: 160),
            
            mainStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            mainStackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            mainStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 40),
            mainStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -40)
            
        ])
        
    }
}
