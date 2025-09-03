//
//  CustomCell.swift
//  Mon Sep 1
//
//  Created by Muharrem Köroğlu on 2.09.2025.
//

import UIKit



class TableViewCustomCell : UITableViewCell {
    
    static let identifier = "CustomCell"
    
    let titleLabel = UILabel()
    let subtitleLabel = UILabel()
    let iconLabel = UILabel()
    let detailButton = UIButton(type: .system)
    
    override init (style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        iconLabel.translatesAutoresizingMaskIntoConstraints = false
        detailButton.translatesAutoresizingMaskIntoConstraints = false
        
        detailButton.setTitle("View Detail", for: .normal)
        
        detailButton.addTarget(
            self,
            action: #selector(detailButtonTapped),
            for: .touchUpInside
        )
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(subtitleLabel)
        contentView.addSubview(iconLabel)
        contentView.addSubview(detailButton)
        
        iconLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor,constant: 8).isActive = true
        iconLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor).isActive = true
        iconLabel.heightAnchor.constraint(equalToConstant: 40).isActive = true
        iconLabel.widthAnchor.constraint(equalToConstant: 40).isActive = true
        
        titleLabel.topAnchor.constraint(equalTo: iconLabel.topAnchor, constant: -4).isActive = true
        titleLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: 8).isActive = true
        
        subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8).isActive = true
        subtitleLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: 8).isActive = true
        
        detailButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8).isActive = true
        detailButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor).isActive = true
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension TableViewCustomCell {
    
    func configure(title: String, subtitle: String, icon: String) {
        self.titleLabel.text = title
        self.subtitleLabel.text = subtitle
        self.iconLabel.text = icon
    }
    
    @objc func detailButtonTapped() {
        print(titleLabel.text ?? "VERİ ALINAMADI")
    }
    
}
