//
//  EmptyView.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import UIKit

protocol EmptyViewDelegate: AnyObject {
    func didTappedStartButton(_ view: EmptyView)
}

class EmptyView: UIView {
    
    weak var delegate: EmptyViewDelegate?

    private lazy var iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "fork.knife.circle")
        imageView.tintColor = .label
        imageView.contentMode = .scaleAspectFill
        return imageView
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "No Food Found"
        label.font = .preferredFont(forTextStyle: .headline)
        label.textColor = .label
        return label
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "No saved foods yet. Add your first one to start keeping track of your favorites."
        label.font = .preferredFont(forTextStyle: .subheadline)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    private lazy var startButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.cornerStyle = .capsule
        config.baseBackgroundColor = .systemBlue
        config.baseForegroundColor = .white
        config.title = "Save New Food"
        config.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16)
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(startButtonTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var iconTitleDescriptionAndSaveButtonStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [iconImageView, titleLabel, descriptionLabel, startButton])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 16
        stackView.setCustomSpacing(32, after: descriptionLabel)
        return stackView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpViews()
        setUpConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

}

private extension EmptyView {
    
    func setUpViews() {
                        
        addSubview(iconTitleDescriptionAndSaveButtonStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            iconTitleDescriptionAndSaveButtonStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            iconTitleDescriptionAndSaveButtonStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
            iconTitleDescriptionAndSaveButtonStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconTitleDescriptionAndSaveButtonStackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            iconImageView.heightAnchor.constraint(equalToConstant: 120),
            iconImageView.widthAnchor.constraint(equalToConstant: 120),
            
        ])
        
    }
    
    @objc func startButtonTapped() {
        delegate?.didTappedStartButton(self)
    }
    
}
