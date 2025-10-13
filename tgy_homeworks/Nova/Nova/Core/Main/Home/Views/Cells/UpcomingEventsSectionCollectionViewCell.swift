//
//  BarcodeSectionCollectionViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 11.10.2025.
//

import UIKit
import ImageDownloaderKit

final class UpcomingEventsSectionCollectionViewCell: UICollectionViewCell {
    
    static var identifier: String = "UpcomingEventsSectionCollectionViewCell"
    
    private let cardView = CardSharedView(frame: .zero)
    
    private let eventImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 32
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let eventNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 1
        return label
    }()
    
    private let eventLocationLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = .systemGray6
        label.numberOfLines = 1
        return label
    }()
    
    private let eventDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = .systemGray4
        label.numberOfLines = 1
        return label
    }()
    
    private let eventTypeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = .systemGray2
        label.numberOfLines = 1
        return label
    }()
    
    private lazy var cellInnerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [eventNameLabel, eventLocationLabel, eventDateLabel, eventTypeLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .leading
        stackView.axis = .vertical
        stackView.spacing = 4
        return stackView
    }()
    
    private lazy var cellOuterStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [eventImageView, cellInnerStackView])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.alignment = .center
        stackView.axis = .horizontal
        stackView.spacing = 8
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
    
}

extension UpcomingEventsSectionCollectionViewCell: CollectionViewSectionSharedProtocol {
    
    func configure(with item: Decodable) {
        
        guard let upcomingEvent = item as? UpcomingEventModel else { return }
        
        eventNameLabel.text = upcomingEvent.name
        eventLocationLabel.text = upcomingEvent.location
        
        guard let formattedISODate = ISO8601DateFormatter.formattedISODate.date(
            from: upcomingEvent.date ?? "N/A"
        ) else {
            return
        }
        
        let formattedDate = DateFormatter.formattedISODate.string(from: formattedISODate)
        
        eventDateLabel.text = formattedDate
        eventTypeLabel.text = upcomingEvent.type?.name
        
        if let imageURLString = upcomingEvent.image?.imageURL,
           let url = URL(string: imageURLString) {
            
            eventImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            eventImageView.image = UIImage(resource: .placeholder)
            eventImageView.contentMode = .scaleAspectFit
            
        }
        
    }
    
}

private extension UpcomingEventsSectionCollectionViewCell {
    
    func setUpCell() {
        
        cardView.addSubview(
            cellOuterStackView
        )
        
        contentView.addSubViews(
            cardView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            eventImageView.widthAnchor.constraint(equalToConstant: 64),
            eventImageView.heightAnchor.constraint(equalToConstant: 64),
            
            cellOuterStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 8),
            cellOuterStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 8),
            cellOuterStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8),
            cellOuterStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -8),
        
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            
        ])
        
    }
    
}
