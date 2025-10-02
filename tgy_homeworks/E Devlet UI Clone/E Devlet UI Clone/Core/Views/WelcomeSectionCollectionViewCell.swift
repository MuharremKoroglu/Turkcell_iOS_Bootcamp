//
//  WelcomeSectionCollectionViewCell.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 30.09.2025.
//

import UIKit

class WelcomeSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "WelcomeSectionCollectionViewCell"
    
    private let cellContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .tertiarySystemBackground
        view.layer.cornerRadius = 12
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.15
        view.layer.shadowRadius = 8
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        return view
    }()
    
    private let cellIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let cellTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        label.textColor = .label
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var cellStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [cellIconImageView, cellTitleLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .leading
        stackView.axis = .vertical
        stackView.spacing = 8
        return stackView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpCell()
        setUpConstraints()
                
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension WelcomeSectionCollectionViewCell: SectionCollectionViewCellProtocol {
    
    func configure(with item: Item) {
        
        cellIconImageView.image = UIImage(systemName: item.image)
        
        switch item.image {
        case "star.fill":
            cellIconImageView.tintColor = .systemYellow
        case "megaphone.fill":
            cellIconImageView.tintColor = .systemOrange
        default:
            cellIconImageView.tintColor = .systemBlue
        }
        
        cellTitleLabel.text = item.title
        
    }
    
}

private extension WelcomeSectionCollectionViewCell {
    
    func setUpCell() {
        
        cellContainerView.addSubview(
            cellStackView
        )
        
        contentView.addSubViews(
            cellContainerView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cellIconImageView.widthAnchor.constraint(equalToConstant: 40),
            cellIconImageView.heightAnchor.constraint(equalToConstant: 40),

            cellTitleLabel.widthAnchor.constraint(equalTo: cellStackView.widthAnchor, multiplier: 0.75),
            
            cellStackView.topAnchor.constraint(equalTo: cellContainerView.topAnchor, constant: 16),
            cellStackView.leadingAnchor.constraint(equalTo: cellContainerView.leadingAnchor, constant: 8),
            cellStackView.trailingAnchor.constraint(equalTo: cellContainerView.trailingAnchor, constant: -8),
            cellStackView.bottomAnchor.constraint(equalTo: cellContainerView.bottomAnchor, constant: -8),
        
            
            cellContainerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cellContainerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cellContainerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cellContainerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            
        ])
        
    }
    
}


