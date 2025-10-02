//
//  FeaturedSectionCollectionViewCell.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 2.10.2025.
//

import UIKit

class FeaturedSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "FeaturedSectionCollectionViewCell"
    
    private let iconContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 8
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.25
        view.layer.shadowRadius = 8
        view.layer.shadowOffset = CGSize(width: 4, height: 4)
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
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .label
        label.numberOfLines = 0
        return label
    }()
    
    private let cellSubtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16)
        label.textColor = .systemGray
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var cellInnerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [cellTitleLabel, cellSubtitleLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .fill
        stackView.axis = .vertical
        stackView.spacing = 4
        return stackView
    }()
    
    private lazy var cellOuterStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [iconContainerView, cellInnerStackView])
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

extension FeaturedSectionCollectionViewCell: SectionCollectionViewCellProtocol {
    
    func configure(with item: Item) {
        
        cellIconImageView.image = UIImage(named: item.image + "_logo")
        cellTitleLabel.text = item.title
        cellSubtitleLabel.text = item.subtitle
        
    }
    
}

private extension FeaturedSectionCollectionViewCell {
    
    func setUpCell() {
        
        iconContainerView.addSubview(
            cellIconImageView
        )
        
        contentView.addSubViews(
            cellOuterStackView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            iconContainerView.heightAnchor.constraint(equalToConstant: 56),
            iconContainerView.widthAnchor.constraint(equalToConstant: 56),
            
            cellIconImageView.centerXAnchor.constraint(equalTo: iconContainerView.centerXAnchor),
            cellIconImageView.centerYAnchor.constraint(equalTo: iconContainerView.centerYAnchor),
            cellIconImageView.widthAnchor.constraint(equalTo: iconContainerView.widthAnchor, multiplier: 0.7),
            cellIconImageView.heightAnchor.constraint(equalTo: iconContainerView.heightAnchor, multiplier: 0.7),
        
            cellOuterStackView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cellOuterStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cellOuterStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cellOuterStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            
        ])
        
    }
    
}
