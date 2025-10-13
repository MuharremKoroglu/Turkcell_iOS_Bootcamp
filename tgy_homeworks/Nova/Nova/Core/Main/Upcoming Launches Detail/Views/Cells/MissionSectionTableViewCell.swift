//
//  MissionSectionTableViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 13.10.2025.
//

import UIKit

final class MissionSectionTableViewCell: UITableViewCell {
    
    static var identifier: String = "MissionSectionTableViewCell"
    
    private let cardView = CardSharedView(frame: .zero)
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 2
        return label
    }()
    
    private let typeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .starGlow
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        label.textColor = .lightGray
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            nameLabel,
            typeLabel,
            descriptionLabel
        ])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.alignment = .leading
        stackView.setCustomSpacing(16, after: typeLabel)
        return stackView
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setUpCell()
        setUpConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension MissionSectionTableViewCell: TableViewSectionSharedProtocol {
    
    func configure(with item: any Decodable) {
        
        guard let mission = item as? LaunchMissionModel else { return }
        
        nameLabel.text = mission.name
        typeLabel.text = mission.type
        descriptionLabel.text = mission.description
    }
}

private extension MissionSectionTableViewCell {
    
    func setUpCell() {
        
        selectionStyle = .none
        backgroundColor = .clear
        
        contentView.addSubview(cardView)
        cardView.addSubview(mainStackView)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            mainStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            mainStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            mainStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
            
        ])
        
    }
    
}
