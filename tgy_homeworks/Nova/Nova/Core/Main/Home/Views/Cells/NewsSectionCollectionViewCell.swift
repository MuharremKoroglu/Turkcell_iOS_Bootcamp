//
//  NewsSectionCollectionViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import UIKit
import ImageDownloaderKit

final class NewsSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "NewsSectionCollectionViewCell"
    
    private let cellImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        return imageView
    }()
    
    private let gradientOverlayView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 12
        view.clipsToBounds = true
        return view
    }()
    
    private let cellTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textAlignment = .left
        label.textColor = .white
        label.numberOfLines = 2
        return label
    }()
    
    private let gradientLayer: CAGradientLayer = {
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor.black.withAlphaComponent(0.0).cgColor,
            UIColor.black.withAlphaComponent(0.75).cgColor,
            UIColor.black.cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5,y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5,y: 1)
        return gradientLayer
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpCell()
        setUpConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        if gradientLayer.frame != gradientOverlayView.bounds {
            gradientLayer.frame = gradientOverlayView.bounds
        }
    }
    
}

extension NewsSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Decodable) {
        
        guard let newsResult = item as? NewsResultModel else { return }
        
        cellTitleLabel.text = newsResult.title ?? "N/A"
        
        if let imageURLString = newsResult.imageURL,
           let url = URL(string: imageURLString) {
            
            cellImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            cellImageView.image = UIImage(resource: .placeholder)
            cellImageView.contentMode = .scaleAspectFit
            
        }
        
        contentView.layoutIfNeeded()
        gradientLayer.frame = gradientOverlayView.bounds
        
    }
}

private extension NewsSectionCollectionViewCell {
    
    func setUpCell() {
        
        gradientOverlayView.layer.insertSublayer(gradientLayer, at: 0)
        
        contentView.addSubViews(
            cellImageView,
            gradientOverlayView,
            cellTitleLabel
        )

    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cellImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cellImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cellImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cellImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            gradientOverlayView.leadingAnchor.constraint(equalTo: cellImageView.leadingAnchor),
            gradientOverlayView.trailingAnchor.constraint(equalTo: cellImageView.trailingAnchor),
            gradientOverlayView.bottomAnchor.constraint(equalTo: cellImageView.bottomAnchor),
            gradientOverlayView.heightAnchor.constraint(equalTo: cellImageView.heightAnchor, multiplier: 0.4),
            
            cellTitleLabel.leadingAnchor.constraint(equalTo: gradientOverlayView.leadingAnchor, constant: 12),
            cellTitleLabel.trailingAnchor.constraint(equalTo: gradientOverlayView.trailingAnchor, constant: -12),
            cellTitleLabel.bottomAnchor.constraint(equalTo: gradientOverlayView.bottomAnchor, constant: -12)
        ])
        
    }
    
}
