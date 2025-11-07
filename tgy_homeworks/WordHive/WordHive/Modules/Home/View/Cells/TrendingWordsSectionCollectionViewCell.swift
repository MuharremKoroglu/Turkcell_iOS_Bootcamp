//
//  TrendingWordsSectionCollectionViewCell.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

final class TrendingWordsSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "TrendingWordsSectionCollectionViewCell"
    
    private let cardView = CardSharedView(frame: .zero)
    
    private let wordLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .obsidianGray
        return label
    }()
    
    private let scoreLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        label.textColor = .softHoney
        return label
    }()
    
    private lazy var contentStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [wordLabel, scoreLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.alignment = .center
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

extension TrendingWordsSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Any) {
        
        guard let scoredWord = item as? ScoredWordModel else { return }
        
        wordLabel.text = scoredWord.word?.capitalized
        
        if let score = scoredWord.score {
            scoreLabel.text = "+\(score)"
            scoreLabel.isHidden = false
        } else {
            scoreLabel.isHidden = true
        }
        
    }
    
}

private extension TrendingWordsSectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubview(cardView)
        cardView.addSubview(contentStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            
            contentStackView.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            contentStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            contentStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16)
            
        ])
        
    }
    
}
