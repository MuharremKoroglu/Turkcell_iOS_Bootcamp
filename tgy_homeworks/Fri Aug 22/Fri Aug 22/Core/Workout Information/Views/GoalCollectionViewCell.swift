//
//  GoalCollectionViewCell.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import UIKit

class GoalCollectionViewCell: UICollectionViewCell {
    
    static let identifier = "GoalCollectionViewCell"
    
    private let emojiLabel: CustomUILabel = CustomUILabel(
        labelFont: UIFont.preferredFont(forTextStyle: .title1),
        labelTextAlignment: .center
    )
    
    private let titleLabel: CustomUILabel = CustomUILabel(
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let descriptionLabel: CustomUILabel = CustomUILabel(
        labelFont: UIFont.systemFont(ofSize: 16),
        labelTextColor: .systemGray,
    )
    
    private let goalStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .center,
        componentSpacing: 5
    )
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpContentView()
        setUpViews()
        setUpConstraints()

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

extension GoalCollectionViewCell {
    
    func configure(with goal: GoalType, selected: Bool) {
        
        emojiLabel.text = goal.goalEmoji
        titleLabel.text = goal.goalTitle
        descriptionLabel.text = goal.goalDescription
        
        if selected {
            contentView.layer.borderColor = UIColor.systemTeal.cgColor
        } else {
            contentView.layer.borderColor = UIColor.systemGray4.cgColor
        }
        
    }

}

private extension GoalCollectionViewCell {
    
    func setUpContentView() {
        
        contentView.layer.cornerRadius = 12
        contentView.layer.borderWidth = 3
        contentView.layer.borderColor = UIColor.systemGray4.cgColor
        contentView.backgroundColor = .systemBackground
        
    }
    
    func setUpViews() {
        
        contentView.addSubViews(
            goalStackView
        )
        
        goalStackView.addArrangedSubview(emojiLabel)
        goalStackView.addArrangedSubview(titleLabel)
        goalStackView.addArrangedSubview(descriptionLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            goalStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            goalStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            goalStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            goalStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            
        ])
        
    }

}
