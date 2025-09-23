//
//  ChatCell.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import UIKit

final class ChatCell: UITableViewCell {
    
	static let identifier = "ChatCell"
	
	private let avatarView: UIView = {
		let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.secondarySystemBackground
        view.layer.cornerRadius = 24
        view.clipsToBounds = true
		return view
	}()
	
	private let initialsLabel: UILabel = {
		let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .label
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textAlignment = .center
		return label
	}()
	
	private let titleLabel: UILabel = {
		let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
		return label
	}()
	
	private let previewLabel: UILabel = {
		let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.numberOfLines = 2
		return label
	}()
	
	private let timeLabel: UILabel = {
		let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .secondaryLabel
        label.textAlignment = .right
		return label
	}()
	
	private let unreadBadge: UILabel = {
		let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textColor = .white
        label.backgroundColor = .systemBlue
        label.textAlignment = .center
        label.clipsToBounds = true
        label.layer.cornerRadius = 10
		return label
	}()
	
    private let separator: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .separator
        return view
    }()
	
	override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
		super.init(style: style, reuseIdentifier: reuseIdentifier)
		
        setUpCell()
        setupViews()
        setUpConstraints()
	}
	
	required init?(coder: NSCoder) {
		super.init(coder: coder)
	}

}

extension ChatCell {
    
    func configure(with chat: Chat) {
        
        initialsLabel.text = chat.avatarInitials
        titleLabel.text = chat.title
        previewLabel.text = chat.lastMessagePreview
        timeLabel.text = DateFormatter.shortFormattedDate.string(from: chat.lastMessageTime)
        
        if chat.unreadCount > 0 {
            unreadBadge.isHidden = false
            unreadBadge.text = "\(chat.unreadCount)"
        } else {
            unreadBadge.isHidden = true
        }
        
    }
    
}

private extension ChatCell {
    
    func setUpCell() {
        
        accessoryType = .disclosureIndicator
        
    }
    
    func setupViews() {
        
        contentView.addSubview(avatarView)
        avatarView.addSubview(initialsLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(previewLabel)
        contentView.addSubview(timeLabel)
        contentView.addSubview(unreadBadge)
        contentView.addSubview(separator)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            avatarView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            avatarView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            avatarView.widthAnchor.constraint(equalToConstant: 48),
            avatarView.heightAnchor.constraint(equalToConstant: 48),
            
            initialsLabel.leadingAnchor.constraint(equalTo: avatarView.leadingAnchor),
            initialsLabel.trailingAnchor.constraint(equalTo: avatarView.trailingAnchor),
            initialsLabel.topAnchor.constraint(equalTo: avatarView.topAnchor),
            initialsLabel.bottomAnchor.constraint(equalTo: avatarView.bottomAnchor),
            
            timeLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            timeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            timeLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 70),
            
            titleLabel.leadingAnchor.constraint(equalTo: avatarView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: timeLabel.leadingAnchor, constant: -8),
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            
            previewLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            previewLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            previewLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            previewLabel.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12),
            
            unreadBadge.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            unreadBadge.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            unreadBadge.widthAnchor.constraint(greaterThanOrEqualToConstant: 20),
            unreadBadge.heightAnchor.constraint(equalToConstant: 20),
            
            separator.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            separator.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            separator.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            separator.heightAnchor.constraint(equalToConstant: 0.5)
        ])
        
    }
    
    
}
