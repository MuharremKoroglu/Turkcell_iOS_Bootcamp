//
//  MessageBubbleCell.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import UIKit

final class MessageBubbleCell: UITableViewCell {
    
	static let identifier = "MessageBubbleCell"
	
    private let bubbleView : UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 16
        return view
    }()
    
    private let messageLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 16)
        return label
    }()
    
	private var leading: NSLayoutConstraint!
	private var trailing: NSLayoutConstraint!
	
	override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
		super.init(style: style, reuseIdentifier: reuseIdentifier)
		
        setUpCell()
        setUpView()
        setUpConstraints()
        
	}
	
	required init?(coder: NSCoder) {
		super.init(coder: coder)
	}
	
}

extension MessageBubbleCell {
    
    func configure(with message: Message) {
        
        messageLabel.text = message.text
        
        if message.isIncoming {
            
            bubbleView.backgroundColor = UIColor.secondarySystemBackground
            messageLabel.textColor = .label
            leading.isActive = true
            trailing.isActive = false
            
        } else {
            
            bubbleView.backgroundColor = UIColor.systemBlue
            messageLabel.textColor = .white
            leading.isActive = false
            trailing.isActive = true
            
        }
        
    }
    
}

private extension MessageBubbleCell {
    
    func setUpCell() {
        
        selectionStyle = .none
        contentView.backgroundColor = .systemBackground
        
    }
    
    func setUpView() {
        
        contentView.addSubview(bubbleView)
        bubbleView.addSubview(messageLabel)
        
        leading = bubbleView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16)
        trailing = bubbleView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        
    }
    
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            bubbleView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            bubbleView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            leading,
            trailing,
            
            messageLabel.topAnchor.constraint(equalTo: bubbleView.topAnchor, constant: 10),
            messageLabel.leadingAnchor.constraint(equalTo: bubbleView.leadingAnchor, constant: 12),
            messageLabel.trailingAnchor.constraint(equalTo: bubbleView.trailingAnchor, constant: -12),
            messageLabel.bottomAnchor.constraint(equalTo: bubbleView.bottomAnchor, constant: -10)
            
        ])
        
    }
    
}
