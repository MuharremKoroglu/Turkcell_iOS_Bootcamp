//
//  OverviewSectionTableViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 13.10.2025.
//

import UIKit
import ImageDownloaderKit

final class OverviewSectionTableViewCell: UITableViewCell {

    static var identifier: String = "OverviewSectionTableViewCell"
    
    private let launchImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        return imageView
    }()
    
    private let launchNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 0
        return label
    }()
    
    private let launchStartDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .systemGray6
        label.numberOfLines = 0
        return label
    }()
    
    private let launchStatusLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        return label
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [launchImageView, launchNameLabel, launchStartDateLabel, launchStatusLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.alignment = .leading
        stackView.setCustomSpacing(20, after: launchImageView)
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


extension OverviewSectionTableViewCell: TableViewSectionSharedProtocol {
    
    func configure(with item: any Decodable) {
        
        guard let upcomingLaunch = item as? UpcomingLaunchModel else { return }
        
        launchNameLabel.text = upcomingLaunch.name
        launchStatusLabel.text = upcomingLaunch.status?.abbrev?.title
        launchStatusLabel.textColor = upcomingLaunch.status?.abbrev?.color
        
        guard let formattedISODate = ISO8601DateFormatter.formattedISODate.date(
            from: upcomingLaunch.startDate ?? "N/A"
        ) else {
            return
        }
        
        let formattedDate = DateFormatter.formattedISODate.string(from: formattedISODate)
        
        launchStartDateLabel.text = formattedDate
        
        
        if let imageURLString = upcomingLaunch.image?.imageURL,
            let url = URL(string: imageURLString) {
            
            launchImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            launchImageView.image = UIImage(resource: .placeholder)
            
        }
        
    }
    
}

private extension OverviewSectionTableViewCell {
    
    func setUpCell() {
        
        selectionStyle = .none
        backgroundColor = .clear
        
        contentView.addSubview(mainStackView)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([

            mainStackView.topAnchor.constraint(equalTo: contentView.topAnchor),
            mainStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            mainStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            mainStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),

            launchImageView.widthAnchor.constraint(equalTo: contentView.widthAnchor),
            launchImageView.heightAnchor.constraint(equalTo: launchImageView.widthAnchor, multiplier: 9.0/16.0)
        ])
        
    }
    
}
