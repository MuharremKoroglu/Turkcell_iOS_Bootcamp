//
//  FeaturedSectionCollectionViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import UIKit
import ImageDownloaderKit

final class AstronautsSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "AstronautsSectionCollectionViewCell"
    
    private let astronautImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.layer.borderWidth = 2
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.layer.cornerRadius = 28
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let astronautNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textColor = .white
        label.numberOfLines = 1
        return label
    }()
    
    private let astronautNationalityLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        label.textColor = .lightGray
        label.numberOfLines = 1
        return label
    }()
    
    private lazy var cellInnerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [astronautNameLabel, astronautNationalityLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .fill
        stackView.axis = .vertical
        stackView.spacing = 4
        return stackView
    }()
    
    private lazy var cellOuterStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [astronautImageView, cellInnerStackView])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .center
        stackView.axis = .horizontal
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

extension AstronautsSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Decodable) {
        
        guard let astronaut = item as? AstronautModel else { return }
        
        astronautNameLabel.text = astronaut.name?.capitalized
        astronautNationalityLabel.text = astronaut.nationality?.first?.name?.capitalized
    
        if let imageURLString = astronaut.image?.imageURL,
           let url = URL(string: imageURLString) {
            
            astronautImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            astronautImageView.image = UIImage(resource: .placeholder)
            astronautImageView.contentMode = .scaleAspectFit
            
        }
        
    }
    
}

private extension AstronautsSectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubViews(
            cellOuterStackView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            astronautImageView.heightAnchor.constraint(equalToConstant: 56),
            astronautImageView.widthAnchor.constraint(equalToConstant: 56),
        
            cellOuterStackView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cellOuterStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cellOuterStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cellOuterStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            
        ])
        
    }
    
}
