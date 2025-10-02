//
//  BarcodeSectionCollectionViewCell 2.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import UIKit

class DiscoverSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "DiscoverSectionCollectionViewCell"
    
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
        imageView.clipsToBounds = true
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
    
    private let cellSubtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .systemGray
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var cellInnerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [cellTitleLabel, cellSubtitleLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .leading
        stackView.axis = .vertical
        stackView.spacing = 4
        return stackView
    }()
    
    private lazy var cellOuterStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [cellIconImageView, cellInnerStackView])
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

extension DiscoverSectionCollectionViewCell: SectionCollectionViewCellProtocol {
    
    func configure(with item: Item) {
        
        cellIconImageView.image = UIImage(systemName: item.image)
        
        switch item.image {
        case "mappin.circle.fill":
            cellIconImageView.tintColor = .systemIndigo
        default:
            cellIconImageView.tintColor = .systemRed
        }
        
        cellTitleLabel.text = item.title
        cellSubtitleLabel.text = item.subtitle
        
    }
    
}

private extension DiscoverSectionCollectionViewCell {
    
    func setUpCell() {
        
        cellContainerView.addSubview(
            cellOuterStackView
        )
        
        contentView.addSubViews(
            cellContainerView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cellIconImageView.widthAnchor.constraint(equalToConstant: 40),
            cellIconImageView.heightAnchor.constraint(equalToConstant: 40),
            
            cellOuterStackView.topAnchor.constraint(equalTo: cellContainerView.topAnchor, constant: 16),
            cellOuterStackView.leadingAnchor.constraint(equalTo: cellContainerView.leadingAnchor, constant: 16),
            cellOuterStackView.trailingAnchor.constraint(equalTo: cellContainerView.trailingAnchor, constant: -16),
            cellOuterStackView.bottomAnchor.constraint(equalTo: cellContainerView.bottomAnchor, constant: -16),
        
            cellContainerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cellContainerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cellContainerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cellContainerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            
        ])
        
    }
    
}
