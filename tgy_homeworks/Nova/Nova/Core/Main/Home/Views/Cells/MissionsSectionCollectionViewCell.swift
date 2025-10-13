//
//  WelcomeSectionCollectionViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import UIKit
import ImageDownloaderKit

final class MissionsSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "MissionsSectionCollectionViewCell"
    
    private let cardView = CardSharedView(frame: .zero)
    
    private let missionIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 28
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.layer.borderWidth = 2
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let missionNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 1
        return label
    }()
    
    private lazy var cellStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [missionIconImageView, missionNameLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .leading
        stackView.axis = .vertical
        stackView.spacing = 4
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

extension MissionsSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Decodable) {
        
        guard let mission = item as? MissionModel else { return }
        
        missionNameLabel.text = mission.name?.capitalized
        
        if let imageURLString = mission.imageURL,
           let url = URL(string: imageURLString) {
            
            missionIconImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            missionIconImageView.image = UIImage(resource: .placeholder)
            missionIconImageView.contentMode = .scaleAspectFit
            
        }
        
        
    }
    
}

private extension MissionsSectionCollectionViewCell {
    
    func setUpCell() {
        
        cardView.addSubview(
            cellStackView
        )
        
        contentView.addSubViews(
            cardView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            missionIconImageView.widthAnchor.constraint(equalToConstant: 56),
            missionIconImageView.heightAnchor.constraint(equalToConstant: 56),

            missionNameLabel.widthAnchor.constraint(equalTo: cellStackView.widthAnchor, multiplier: 0.95),
            
            cellStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            cellStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 8),
            cellStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8),
            cellStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -8),
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            
        ])
        
    }
    
}
