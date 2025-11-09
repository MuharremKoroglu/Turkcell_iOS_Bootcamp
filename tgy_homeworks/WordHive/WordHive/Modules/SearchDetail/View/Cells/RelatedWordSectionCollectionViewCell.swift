//
//  RelatedWordSectionCollectionViewCell.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 8.11.2025.
//

import UIKit

final class RelatedWordSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "RelatedWordSectionCollectionViewCell"
    
    private let cardSharedView = CardSharedView(frame: .zero)
    
    private let wordLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .obsidianGray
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

extension RelatedWordSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Any) {
        guard let scoredWord = item as? ScoredWordModel else { return }
        
        wordLabel.text = scoredWord.word?.capitalized

    }
}

private extension RelatedWordSectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubview(cardSharedView)
        cardSharedView.addSubview(wordLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardSharedView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            cardSharedView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardSharedView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardSharedView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            
            wordLabel.centerYAnchor.constraint(equalTo: cardSharedView.centerYAnchor),
            wordLabel.leadingAnchor.constraint(equalTo: cardSharedView.leadingAnchor, constant: 16),
            wordLabel.trailingAnchor.constraint(equalTo: cardSharedView.trailingAnchor, constant: -16)
            
        ])
        
    }
    
}
