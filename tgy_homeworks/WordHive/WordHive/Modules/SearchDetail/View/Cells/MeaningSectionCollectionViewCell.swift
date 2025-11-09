//
//  MeaningSectionCollectionViewCell.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 8.11.2025.
//

import UIKit

final class MeaningSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "MeaningSectionCollectionViewCell"
    
    private let cardSharedView = CardSharedView(frame: .zero)
    
    private let partOfSpeechLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        label.textColor = .softHoney
        return label
    }()
    
    private let definitionsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 10
        return stackView
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [partOfSpeechLabel, definitionsStackView])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .leading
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
    
    override func prepareForReuse() {
        super.prepareForReuse()
        definitionsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
    }
}

extension MeaningSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Any) {
        guard let meaning = item as? MeaningModel else { return }
        
        partOfSpeechLabel.text = meaning.partOfSpeech?.title
        
        for definition in meaning.definitions {
            let definitionView = createDefinitionView(
                definition: definition.definition,
                example: definition.example
            )
            definitionsStackView.addArrangedSubview(definitionView)
        }
    }
}

private extension MeaningSectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubview(cardSharedView)
        cardSharedView.addSubview(mainStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardSharedView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardSharedView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardSharedView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardSharedView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            mainStackView.topAnchor.constraint(equalTo: cardSharedView.topAnchor, constant: 20),
            mainStackView.leadingAnchor.constraint(equalTo: cardSharedView.leadingAnchor, constant: 20),
            mainStackView.trailingAnchor.constraint(equalTo: cardSharedView.trailingAnchor, constant: -20),
            mainStackView.bottomAnchor.constraint(equalTo: cardSharedView.bottomAnchor, constant: -20).withPriority(.defaultHigh)
            
        ])
        
    }
    
    func createDefinitionView(
        definition: String?,
        example: String?
    ) -> UIView {
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.alignment = .leading
        
        let definitionLabel = UILabel()
        definitionLabel.text = "• \(definition ?? "")"
        definitionLabel.numberOfLines = 0
        definitionLabel.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        definitionLabel.textColor = .darkGray
        
        stackView.addArrangedSubview(definitionLabel)
        
        if let example = example, !example.isEmpty {
            let exampleLabel = UILabel()
            exampleLabel.text = "\"\(example)\""
            exampleLabel.numberOfLines = 0
            exampleLabel.font = UIFont.italicSystemFont(ofSize: 14)
            exampleLabel.textColor = .gray
            
            stackView.addArrangedSubview(exampleLabel)
        }
        
        return stackView
        
    }
    
}
