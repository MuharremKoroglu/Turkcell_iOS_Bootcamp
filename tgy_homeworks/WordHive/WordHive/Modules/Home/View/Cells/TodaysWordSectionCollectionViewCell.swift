//
//  TodaysWordSectionCollectionViewCell.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

protocol TodaysWordSectionCollectionViewCellDelegate: AnyObject {
    func didTappedAudioButton()
}

final class TodaysWordSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "TodaysWordSectionCollectionViewCell"
    
    weak var delegate: TodaysWordSectionCollectionViewCellDelegate?
    
    private let cardView = CardSharedView(frame: .zero)
    
    private lazy var audioButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        let config = UIImage.SymbolConfiguration(pointSize: 32, weight: .medium)
        button.setImage(UIImage(systemName: "speaker.wave.2.circle.fill", withConfiguration: config), for: .normal)
        button.addTarget(self, action: #selector(didTappedAudioButton), for: .touchUpInside)
        return button
    }()
    
    private let wordLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 34, weight: .heavy)
        label.textColor = .obsidianGray
        return label
    }()
    
    private let phoneticLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textColor = .gray
        return label
    }()
    
    private let meaningsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        return stackView
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [wordLabel, phoneticLabel, meaningsStackView])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.spacing = 16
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
        meaningsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
    }
}

extension TodaysWordSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Any) {
        guard let wordModel = item as? WordModel else { return }
        
        wordLabel.text = wordModel.word?.capitalized ?? "Word"
        phoneticLabel.text = wordModel.phonetics.first(where: { $0.text != nil })?.text ?? ""
        
        let availableAudio = wordModel.phonetics.first(where: {
            $0.audio != nil && !$0.audio!.isEmpty
        })
        
        if availableAudio?.audio != nil {
            
            audioButton.isEnabled = true
            audioButton.tintColor = .softHoney
            
        } else {
            
            audioButton.isEnabled = false
            audioButton.tintColor = .systemGray4
            
        }
                
        var uniquePartsOfSpeech = Set<String>()
        
        for meaning in wordModel.meanings {
            
            guard let partOfSpeech = meaning.partOfSpeech?.title,
                  !uniquePartsOfSpeech.contains(partOfSpeech),
                  let definition = meaning.definitions.first else { continue }
            
            uniquePartsOfSpeech.insert(partOfSpeech)
            
            let meaningView = createMeaningView(
                partOfSpeech: partOfSpeech,
                definition: definition.definition,
                example: definition.example
            )
            
            meaningsStackView.addArrangedSubview(meaningView)
            
        }
        
    }
    
}

private extension TodaysWordSectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubview(cardView)
        
        cardView.addSubViews(
            mainStackView,
            audioButton
        )

    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            audioButton.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            audioButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            
            mainStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 24),
            mainStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 24),
            mainStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -24),
            mainStackView.bottomAnchor.constraint(lessThanOrEqualTo: cardView.bottomAnchor, constant: -24)
            
        ])
        
    }
    
    func createMeaningView(partOfSpeech: String, definition: String?, example: String?) -> UIView {
        let container = UIStackView()
        container.axis = .vertical
        container.spacing = 4
        
        let partOfSpeechLabel = UILabel()
        partOfSpeechLabel.text = partOfSpeech
        partOfSpeechLabel.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        partOfSpeechLabel.textColor = .softHoney
        
        let definitionLabel = UILabel()
        definitionLabel.text = definition
        definitionLabel.numberOfLines = 0
        definitionLabel.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        definitionLabel.textColor = .darkGray
        
        container.addArrangedSubview(partOfSpeechLabel)
        container.addArrangedSubview(definitionLabel)
        
        if let example {
            let exampleLabel = UILabel()
            exampleLabel.text = "\"\(example)\""
            exampleLabel.numberOfLines = 0
            exampleLabel.font = UIFont.italicSystemFont(ofSize: 14)
            exampleLabel.textColor = .gray
            container.addArrangedSubview(exampleLabel)
        }
        
        return container
    }
    
    @objc func didTappedAudioButton() {
        delegate?.didTappedAudioButton()
    }
    
}
