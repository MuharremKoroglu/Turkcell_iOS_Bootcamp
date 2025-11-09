//
//  RecentSearchesTableViewCell.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import UIKit

final class RecentSearchesTableViewCell: UITableViewCell {
    
    static let identifier: String = "RecentSearchesTableViewCell"
    
    private let cardSharedView = CardSharedView(frame: .zero)
    
    private let searchIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "magnifyingglass")
        imageView.tintColor = .gray
        return imageView
    }()
    
    private let recentSearchedWord: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .obsidianGray
        label.accessibilityIdentifier = "RecentSearchWordLabel"
        return label
    }()
    
    private let arrowIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "chevron.right"))
        imageView.tintColor = .gray
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private lazy var leftContentStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [searchIcon, recentSearchedWord])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .center
        return stackView
    }()
    
    private lazy var recentSearchStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [leftContentStackView, arrowIcon])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.alignment = .center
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

extension RecentSearchesTableViewCell {
    
    func configure(with word: String) {
        recentSearchedWord.text = word
    }
    
}

private extension RecentSearchesTableViewCell {
    
    func setUpCell() {
        
        selectionStyle = .none
        backgroundColor = .clear
        
        cardSharedView.addSubview(recentSearchStackView)
        
        contentView.addSubview(cardSharedView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardSharedView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardSharedView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardSharedView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardSharedView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            recentSearchStackView.centerYAnchor.constraint(equalTo: cardSharedView.centerYAnchor),
            recentSearchStackView.leadingAnchor.constraint(equalTo: cardSharedView.leadingAnchor, constant: 8),
            recentSearchStackView.trailingAnchor.constraint(equalTo: cardSharedView.trailingAnchor, constant: -8),
            
            searchIcon.widthAnchor.constraint(equalToConstant: 20),
            searchIcon.heightAnchor.constraint(equalToConstant: 20),
            
            arrowIcon.widthAnchor.constraint(equalToConstant: 14),
            arrowIcon.heightAnchor.constraint(equalToConstant: 18)

        ])
        
    }

}
