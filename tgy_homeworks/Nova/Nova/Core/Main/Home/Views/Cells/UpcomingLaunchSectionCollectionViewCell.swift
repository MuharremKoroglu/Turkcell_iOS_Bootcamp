//
//  UpcomingLaunchSectionCollectionViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 10.10.2025.
//

import UIKit
import ImageDownloaderKit

final class UpcomingLaunchSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "UpcomingLaunchSectionCollectionViewCell"
    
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
    
    private let launchImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 50
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        label.textAlignment = .center
        label.textColor = .white
        label.numberOfLines = 1
        return label
    }()
    
    private let padNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textAlignment = .center
        label.textColor = .lightGray
        label.numberOfLines = 1
        return label
    }()
    
    private let locationLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textAlignment = .center
        label.textColor = .systemGray3
        label.numberOfLines = 1
        return label
    }()
    
    private let countdownLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.monospacedSystemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .center
        label.textColor = .starGlow
        return label
    }()
    
    private lazy var infoStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [nameLabel, padNameLabel, locationLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 4
        return stackView
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [launchImageView, infoStackView, countdownLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        stackView.axis = .vertical
        return stackView
    }()
    
    private var countdownTimer: Timer?
    private var launchDate: Date?
    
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
        countdownTimer?.invalidate()
        countdownTimer = nil
        launchImageView.image = nil
        countdownLabel.text = "..."
    }
    
    deinit {
        countdownTimer?.invalidate()
    }
    
}

extension UpcomingLaunchSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: any Decodable) {
        
        guard let upcomingLaunchResult = item as? UpcomingLaunchModel else { return }
        
        nameLabel.text = upcomingLaunchResult.name?.uppercased() ?? "N/A"
        padNameLabel.text = upcomingLaunchResult.pad?.name?.capitalized ?? "N/A"
        locationLabel.text = upcomingLaunchResult.pad?.location?.name?.capitalized ?? "N/A"
        statusBadgeLabel.text = upcomingLaunchResult.status?.abbrev?.title
        statusBadgeContainer.backgroundColor = upcomingLaunchResult.status?.abbrev?.color
        
        if let imageURLString = upcomingLaunchResult.image?.imageURL,
           let url = URL(string: imageURLString) {
            
            launchImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            launchImageView.image = UIImage(resource: .placeholder)
            launchImageView.contentMode = .scaleAspectFit
            
        }
        
        if let startDateString = upcomingLaunchResult.startDate {
            
            self.launchDate = ISO8601DateFormatter.formattedISODate.date(from: startDateString)
            startCountdown()
            
        }
        
    }

}

private extension UpcomingLaunchSectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.backgroundColor = .clear
        contentView.addSubview(cardView)
        
        statusBadgeContainer.addSubview(statusBadgeLabel)
        
        cardView.addSubViews(
            mainStackView,
            statusBadgeContainer
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([

            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            launchImageView.widthAnchor.constraint(equalToConstant: 100),
            launchImageView.heightAnchor.constraint(equalToConstant: 100),
            
            statusBadgeContainer.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 12),
            statusBadgeContainer.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            statusBadgeContainer.heightAnchor.constraint(equalToConstant: 20),
            
            statusBadgeLabel.topAnchor.constraint(equalTo: statusBadgeContainer.topAnchor, constant: 2),
            statusBadgeLabel.bottomAnchor.constraint(equalTo: statusBadgeContainer.bottomAnchor, constant: -2),
            statusBadgeLabel.leadingAnchor.constraint(equalTo: statusBadgeContainer.leadingAnchor, constant: 8),
            statusBadgeLabel.trailingAnchor.constraint(equalTo: statusBadgeContainer.trailingAnchor, constant: -8),
            
            mainStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            mainStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            mainStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16),

        ])
        
    }
    
    func startCountdown() {

        countdownTimer?.invalidate()
        
        countdownTimer = Timer.scheduledTimer(
            timeInterval: 1.0,
            target: self,
            selector: #selector(updateCountdownLabel),
            userInfo: nil,
            repeats: true
        )
    }
    
    func backgroundColor(for status: String) -> UIColor {
        let abbrev = LaunchStatusAbbrevType(rawValue: status.lowercased())
        
        switch abbrev {
        case .go, .inFlight:
            return .systemGreen
        case .tbd, .tbc:
            return .systemOrange
        case .failure, .partialFailure:
            return .systemRed
        case .hold:
            return .systemYellow
        default:
            return .systemGray
        }
    }
    
    @objc func updateCountdownLabel() {
        
        guard let launchDate = launchDate else {
            countdownLabel.text = "Date Unknown"
            countdownTimer?.invalidate()
            return
        }
        
        let timeRemaining = launchDate.timeIntervalSinceNow
        
        if timeRemaining > 0 {
            
            countdownLabel.text = DateComponentsFormatter.formattedTimerDate.string(from: timeRemaining)
            
        } else {
            
            countdownLabel.text = "Launched 🚀"
            countdownTimer?.invalidate()
            
        }
        
    }
    
}
