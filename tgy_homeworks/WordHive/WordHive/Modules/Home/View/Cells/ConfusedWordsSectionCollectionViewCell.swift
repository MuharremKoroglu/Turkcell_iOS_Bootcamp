//
//  ConfusedWordsSectionCollectionViewCell.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

final class ConfusedWordsSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "ConfusedWordsSectionCollectionViewCell"
    
    private let cardView = CardSharedView(frame: .zero)
    
    private let wordALabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .heavy)
        label.textColor = .obsidianGray
        return label
    }()
    
    private let phoneticALabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        label.textColor = .gray
        return label
    }()
    
    private let definitionALabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = .darkGray
        label.numberOfLines = 3
        return label
    }()
    
    private lazy var stackViewA: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [wordALabel, phoneticALabel, definitionALabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.spacing = 4
        return stackView
    }()
    
    private let dividerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemGray5
        return view
    }()
    
    private let dividerIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "arrow.up.arrow.down.circle.fill")
        imageView.tintColor = .softHoney
        imageView.backgroundColor = .white
        return imageView
    }()
    
    private let wordBLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .heavy)
        label.textColor = .obsidianGray
        label.textAlignment = .right
        return label
    }()
    
    private let phoneticBLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        label.textColor = .gray
        label.textAlignment = .right
        return label
    }()
    
    private let definitionBLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = .darkGray
        label.textAlignment = .right
        label.numberOfLines = 2
        return label
    }()
    
    private lazy var stackViewB: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [wordBLabel, phoneticBLabel, definitionBLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .trailing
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

extension ConfusedWordsSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Any) {
        
        guard let confusedWord = item as? ConfusedWordsModel else { return }
        
        wordALabel.text = confusedWord.wordA.word?.capitalized
        phoneticALabel.text = confusedWord.wordA.phonetics.first(where: {$0.text != nil})?.text
        definitionALabel.text = confusedWord.wordA.meanings.first?.definitions.first?.definition
        
        wordBLabel.text = confusedWord.wordB.word?.capitalized
        phoneticBLabel.text = confusedWord.wordB.phonetics.first(where: {$0.text != nil})?.text
        definitionBLabel.text = confusedWord.wordB.meanings.first?.definitions.first?.definition
        
    }
}

private extension ConfusedWordsSectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubview(cardView)
        
        cardView.addSubViews(
            dividerView,
            dividerIcon,
            stackViewA,
            stackViewB
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            dividerView.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            dividerView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 24),
            dividerView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -24),
            dividerView.heightAnchor.constraint(equalToConstant: 1),
            
            dividerIcon.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            dividerIcon.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            dividerIcon.widthAnchor.constraint(equalToConstant: 32),
            dividerIcon.heightAnchor.constraint(equalToConstant: 32),
            
            stackViewA.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            stackViewA.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            stackViewA.trailingAnchor.constraint(lessThanOrEqualTo: cardView.trailingAnchor, constant: -20),
            stackViewA.bottomAnchor.constraint(lessThanOrEqualTo: dividerView.topAnchor, constant: -12),
            
            stackViewB.topAnchor.constraint(greaterThanOrEqualTo: dividerView.bottomAnchor, constant: 12),
            stackViewB.leadingAnchor.constraint(greaterThanOrEqualTo: cardView.leadingAnchor, constant: 20),
            stackViewB.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            stackViewB.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20)
            
        ])
        
    }
    
}
