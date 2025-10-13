//
//  ProviderSectionTableViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 13.10.2025.
//

import UIKit
import ImageDownloaderKit

final class ProviderSectionTableViewCell: UITableViewCell {
        
    static var identifier: String = "ProviderSectionTableViewCell"
        
    private let cardView = CardSharedView(frame: .zero)
    
    private let providerLogoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let providerNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 2
        return label
    }()
    
    private let providerCountryLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .systemGray
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = .lightGray
        label.numberOfLines = 0
        return label
    }()
    
    private let foundingYearLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .starGlow
        return label
    }()
    
    private let administratorLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        label.textColor = .starGlow
        return label
    }()
    
    private let statsContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        view.layer.cornerRadius = 8
        return view
    }()
    
    private let totalLaunchesTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Total"
        return label
    }()
    
    private let totalLaunchesValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let successfulLaunchesTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Success"
        return label
    }()
    
    private let successfulLaunchesValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let failedLaunchesTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Failed"
        return label
    }()
    
    private let failedLaunchesValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private lazy var headerStackView: UIStackView = {
        let labelsStack = UIStackView(arrangedSubviews: [providerNameLabel, providerCountryLabel])
        labelsStack.axis = .vertical
        labelsStack.spacing = 4
        labelsStack.alignment = .leading
        
        let stackView = UIStackView(arrangedSubviews: [providerLogoImageView, labelsStack])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 16
        stackView.alignment = .center
        return stackView
    }()
    
    private lazy var detailsStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [foundingYearLabel, administratorLabel])
        stackView.axis = .vertical
        stackView.spacing = 2
        stackView.alignment = .leading
        return stackView
    }()
    
    private lazy var statsStackView: UIStackView = {
        
        let totalStack = UIStackView(arrangedSubviews: [totalLaunchesValueLabel, totalLaunchesTitleLabel])
        totalStack.axis = .vertical
        totalStack.alignment = .center
        totalStack.spacing = 2
        
        let successStack = UIStackView(arrangedSubviews: [successfulLaunchesValueLabel, successfulLaunchesTitleLabel])
        successStack.axis = .vertical
        successStack.alignment = .center
        successStack.spacing = 2
        
        let failedStack = UIStackView(arrangedSubviews: [failedLaunchesValueLabel, failedLaunchesTitleLabel])
        failedStack.axis = .vertical
        failedStack.alignment = .center
        failedStack.spacing = 2
        
        let stackView = UIStackView(arrangedSubviews: [totalStack, successStack, failedStack])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .center
        return stackView
    }()
    
    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            headerStackView,
            detailsStackView,
            descriptionLabel,
            statsContainerView
        ])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.alignment = .fill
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

extension ProviderSectionTableViewCell: TableViewSectionSharedProtocol {
    
    func configure(with item: any Decodable) {
        
        guard let provider = item as? LaunchServiceProviderModel else { return }
        
        providerNameLabel.text = provider.name
        providerCountryLabel.text = provider.country?.first?.name
        descriptionLabel.text = provider.description
        administratorLabel.text = provider.administrator
        
        totalLaunchesValueLabel.text = provider.totalLaunchCount.map { String($0) } ?? "-"
        successfulLaunchesValueLabel.text = provider.successfulLaunchCount.map { String($0) } ?? "-"
        failedLaunchesValueLabel.text = provider.failedLaunchCount.map { String($0) } ?? "-"
        
        if let year = provider.foundingYear {
            
            foundingYearLabel.text = "Founded: \(year)"
            foundingYearLabel.isHidden = false
            
        } else {
            
            foundingYearLabel.isHidden = true
            
        }
        
        if let logoURLString = provider.logo?.imageURL,
           let url = URL(string: logoURLString) {
            
            providerLogoImageView.loadImage(
                from: url,
                placeholder: UIImage(systemName: "photo")
            )
            
        } else {
            
            providerLogoImageView.image = UIImage(systemName: "photo")
            
        }
        
    }
}

private extension ProviderSectionTableViewCell {
    
    func setUpCell() {
        
        selectionStyle = .none
        backgroundColor = .clear
        
        contentView.addSubview(cardView)
        
        statsContainerView.addSubview(statsStackView)
        
        cardView.addSubview(mainStackView)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            providerLogoImageView.widthAnchor.constraint(equalToConstant: 60),
            providerLogoImageView.heightAnchor.constraint(equalToConstant: 60),
            
            mainStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            mainStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            mainStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16),
            
            statsStackView.topAnchor.constraint(equalTo: statsContainerView.topAnchor, constant: 8),
            statsStackView.leadingAnchor.constraint(equalTo: statsContainerView.leadingAnchor, constant: 8),
            statsStackView.trailingAnchor.constraint(equalTo: statsContainerView.trailingAnchor, constant: -8),
            statsStackView.bottomAnchor.constraint(equalTo: statsContainerView.bottomAnchor, constant: -8)
            
        ])
        
    }
    
}
