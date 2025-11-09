//
//  FilterButtonCollectionViewCell.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 8.11.2025.
//

import UIKit

final class FilterButtonCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "FilterButtonCollectionViewCell"
    
    private let cardSharedView = CardSharedView(frame: .zero)
    
    private let filterTypeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .obsidianGray
        label.textAlignment = .center
        return label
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

extension FilterButtonCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Any) {
        guard let filterItem = item as? FilterItem else { return }
        
        filterTypeLabel.text = filterItem.speechType?.title ?? "All"
        
        if filterItem.isSelected {
            cardSharedView.updateBackgroundColor(.softHoney)
            filterTypeLabel.textColor = .white
        } else {
            cardSharedView.updateBackgroundColor(.white)
            filterTypeLabel.textColor = .darkGray
        }
        
    }
}

private extension FilterButtonCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubview(cardSharedView)
        cardSharedView.addSubview(filterTypeLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardSharedView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            cardSharedView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardSharedView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardSharedView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            
            filterTypeLabel.centerYAnchor.constraint(equalTo: cardSharedView.centerYAnchor),
            filterTypeLabel.leadingAnchor.constraint(equalTo: cardSharedView.leadingAnchor, constant: 16),
            filterTypeLabel.trailingAnchor.constraint(equalTo: cardSharedView.trailingAnchor, constant: -16)
            
        ])
        
    }
    
}
