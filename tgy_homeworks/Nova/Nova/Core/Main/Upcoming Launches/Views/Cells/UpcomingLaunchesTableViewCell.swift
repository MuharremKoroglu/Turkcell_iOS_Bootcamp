//
//  UpcomingLaunchesTableViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit
import ImageDownloaderKit

final class UpcomingLaunchesTableViewCell: UITableViewCell {
    
    static let identifier: String = "UpcomingLaunchesTableViewCell"
    
    private let cardView = CardSharedView(frame: .zero)
    
    private let statusBadgeContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 8
        view.layer.masksToBounds = true
        return view
    }()
    
    private let statusBadgeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 12, weight: .heavy)
        label.textColor = .white
        label.textAlignment = .center
        label.layer.cornerRadius = 8
        label.layer.masksToBounds = true
        return label
    }()
    
    private let upcomingLaunchImageView : UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let upcomingLaunchNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.textAlignment = .left
        label.textColor = .white
        label.numberOfLines = 1
        return label
    }()
    
    private let upcomingLaunchProviderNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14, weight: .bold)
        label.textAlignment = .left
        label.numberOfLines = 1
        label.textColor = .systemGray6
        return label
    }()
    
    private let upcomingLaunchPadNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textAlignment = .left
        label.numberOfLines = 1
        label.textColor = .systemGray4
        return label
    }()
    
    private let upcomingLaunchLocationNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textAlignment = .left
        label.numberOfLines = 1
        label.textColor = .systemGray2
        return label
    }()
    
    private let upcomingLaunchStartDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textAlignment = .left
        label.numberOfLines = 1
        label.textColor = .systemGray
        return label
    }()
    
    private lazy var innerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            upcomingLaunchNameLabel,
            upcomingLaunchProviderNameLabel,
            upcomingLaunchPadNameLabel,
            upcomingLaunchLocationNameLabel,
            upcomingLaunchStartDateLabel,
            statusBadgeContainer
        ])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    private lazy var outerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            upcomingLaunchImageView,
            innerStackView,
        ])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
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

extension UpcomingLaunchesTableViewCell {
    
    func configure(with upcomingLaunch: UpcomingLaunchModel?) {
        
        upcomingLaunchNameLabel.text = upcomingLaunch?.name?.capitalized
        upcomingLaunchProviderNameLabel.text = upcomingLaunch?.provider?.name?.capitalized
        upcomingLaunchPadNameLabel.text = upcomingLaunch?.pad?.name?.capitalized
        upcomingLaunchLocationNameLabel.text = upcomingLaunch?.pad?.location?.name?.capitalized
        statusBadgeLabel.text = upcomingLaunch?.status?.abbrev?.title
        statusBadgeContainer.backgroundColor = upcomingLaunch?.status?.abbrev?.color
        
        guard let formattedISODate = ISO8601DateFormatter.formattedISODate.date(
            from: upcomingLaunch?.startDate ?? "N/A"
        ) else {
            return
        }
        
        let formattedDate = DateFormatter.formattedISODate.string(from: formattedISODate)
        
        upcomingLaunchStartDateLabel.text = formattedDate
        
        if let imageURLString = upcomingLaunch?.image?.imageURL,
           let url = URL(string: imageURLString) {
            
            upcomingLaunchImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            upcomingLaunchImageView.image = UIImage(resource: .placeholder)
            upcomingLaunchImageView.contentMode = .scaleAspectFit
            
        }
        
    }
    
}

private extension UpcomingLaunchesTableViewCell {
    
    func setUpCell() {
        
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubview(cardView)
        
        statusBadgeContainer.addSubview(statusBadgeLabel)
        
        cardView.addSubViews(
            outerStackView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            upcomingLaunchImageView.widthAnchor.constraint(equalToConstant: 100),
            upcomingLaunchImageView.heightAnchor.constraint(equalToConstant: 150),
            
            statusBadgeContainer.heightAnchor.constraint(equalToConstant: 20),
            
            statusBadgeLabel.topAnchor.constraint(equalTo: statusBadgeContainer.topAnchor, constant: 2),
            statusBadgeLabel.bottomAnchor.constraint(equalTo: statusBadgeContainer.bottomAnchor, constant: -2),
            statusBadgeLabel.leadingAnchor.constraint(equalTo: statusBadgeContainer.leadingAnchor, constant: 8),
            statusBadgeLabel.trailingAnchor.constraint(equalTo: statusBadgeContainer.trailingAnchor, constant: -8),
            
            outerStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 8),
            outerStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 8),
            outerStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8),
            outerStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -8),
            
        ])
        
    }
    
}
