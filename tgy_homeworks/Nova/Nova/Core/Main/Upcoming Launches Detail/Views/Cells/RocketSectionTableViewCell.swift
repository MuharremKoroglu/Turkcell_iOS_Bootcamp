//
//  RocketSectionTableViewCell.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 13.10.2025.
//

import UIKit
import ImageDownloaderKit

final class RocketSectionTableViewCell: UITableViewCell {
    
    static var identifier: String = "RocketSectionTableViewCell"
    
    private let cardView = CardSharedView(frame: .zero)
    
    private let rocketImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        return imageView
    }()
    
    private let fullNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 2
        return label
    }()
    
    private let manufacturerLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .systemGray
        return label
    }()
    
    private let specsContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        view.layer.cornerRadius = 8
        return view
    }()
    
    private let lengthValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let lengthTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Length (m)"
        return label
    }()
    
    private let diameterValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let diameterTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Diameter (m)"
        return label
    }()
    
    private let massValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let massTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Mass (t)"
        return label
    }()
    
    private let performanceContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        view.layer.cornerRadius = 8
        return view
    }()
    
    private let stagesValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let stagesTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Stages"
        return label
    }()
    
    private let leoCapacityValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let leoCapacityTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "LEO Capacity (kg)"
        return label
    }()
    
    private let thrustValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let thrustTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Thrust (kN)"
        return label
    }()
    
    private let maidenFlightLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .starGlow
        label.textAlignment = .center
        return label
    }()
    
    private let statsContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        view.layer.cornerRadius = 8
        return view
    }()
    
    private let totalLaunchesValueLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let totalLaunchesTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        label.text = "Total"
        return label
    }()
    
    private let successfulLaunchesValueLabel: UILabel = {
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
    
    private let failedLaunchesValueLabel: UILabel = {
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
    
    private lazy var titleStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [fullNameLabel, manufacturerLabel])
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.alignment = .leading
        return stackView
    }()
    
    private lazy var specsStackView: UIStackView = {
        let lengthStack = UIStackView(arrangedSubviews: [lengthValueLabel, lengthTitleLabel])
        lengthStack.axis = .vertical
        lengthStack.alignment = .center
        lengthStack.spacing = 2
        
        let diameterStack = UIStackView(arrangedSubviews: [diameterValueLabel, diameterTitleLabel])
        diameterStack.axis = .vertical
        diameterStack.alignment = .center
        diameterStack.spacing = 2
        
        let massStack = UIStackView(arrangedSubviews: [massValueLabel, massTitleLabel])
        massStack.axis = .vertical
        massStack.alignment = .center
        massStack.spacing = 2
        
        let stackView = UIStackView(arrangedSubviews: [lengthStack, diameterStack, massStack])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .center
        return stackView
    }()
    
    private lazy var performanceStackView: UIStackView = {
        let stagesStack = UIStackView(arrangedSubviews: [stagesValueLabel, stagesTitleLabel])
        stagesStack.axis = .vertical
        stagesStack.alignment = .center
        stagesStack.spacing = 2
        
        let leoStack = UIStackView(arrangedSubviews: [leoCapacityValueLabel, leoCapacityTitleLabel])
        leoStack.axis = .vertical
        leoStack.alignment = .center
        leoStack.spacing = 2
        
        let thrustStack = UIStackView(arrangedSubviews: [thrustValueLabel, thrustTitleLabel])
        thrustStack.axis = .vertical
        thrustStack.alignment = .center
        thrustStack.spacing = 2
        
        let stackView = UIStackView(arrangedSubviews: [stagesStack, leoStack, thrustStack])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .center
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
            rocketImageView,
            titleStackView,
            maidenFlightLabel,
            specsContainerView,
            performanceContainerView,
            statsContainerView
        ])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .fill
        stackView.setCustomSpacing(8, after: titleStackView)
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

extension RocketSectionTableViewCell: TableViewSectionSharedProtocol {
    
    func configure(with item: any Decodable) {
        
        guard let rocket = item as? LaunchRocketModel,
              let config = rocket.configuration else { return }
        
        fullNameLabel.text = config.fullName
        manufacturerLabel.text = config.manufacturer?.name
        
        lengthValueLabel.text = config.lenght.map { "\($0)" } ?? "-"
        diameterValueLabel.text = config.diameter.map { "\($0)" } ?? "-"
        massValueLabel.text = config.launchMass.map { "\($0)" } ?? "-"
        
        if let min = config.minStage,
           let max = config.maxStage {
            
            stagesValueLabel.text = (min == max) ? "\(min)" : "\(min)-\(max)"
            
        } else {
            
            stagesValueLabel.text = "-"
            
        }
        
        leoCapacityValueLabel.text = config.leoCapacity.map { "\($0)" } ?? "-"
        thrustValueLabel.text = config.toThrust.map { "\($0)" } ?? "-"
        
        if let maidenFlightString = config.maidenFlight,
           let date = DateFormatter.maidenFlightDateFormatter.date(from: maidenFlightString) {
            
            let displayString = DateFormatter.formattedMaidenFlightDate.string(from: date)
            
            maidenFlightLabel.text = "Maiden Flight: \(displayString)"
            
        }
        
        totalLaunchesValueLabel.text = config.totalLaunchCount.map { String($0) } ?? "-"
        successfulLaunchesValueLabel.text = config.successfulLaunchCount.map { String($0) } ?? "-"
        failedLaunchesValueLabel.text = config.failedLaunchCount.map { String($0) } ?? "-"
        
        if let imageURLString = config.image?.imageURL,
           let url = URL(string: imageURLString) {
            
            rocketImageView.loadImage(
                from: url,
                placeholder: UIImage(resource: .placeholder)
            )
            
        } else {
            
            rocketImageView.image = UIImage(resource: .placeholder)
            
        }
        
    }
    
}

private extension RocketSectionTableViewCell {
    
    func setUpCell() {
        
        selectionStyle = .none
        backgroundColor = .clear
        
        contentView.addSubview(cardView)
        specsContainerView.addSubview(specsStackView)
        performanceContainerView.addSubview(performanceStackView)
        statsContainerView.addSubview(statsStackView)
        cardView.addSubview(mainStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            rocketImageView.heightAnchor.constraint(equalTo: rocketImageView.widthAnchor, multiplier: 0.6),
            
            mainStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            mainStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            mainStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16),
            
            specsStackView.topAnchor.constraint(equalTo: specsContainerView.topAnchor, constant: 8),
            specsStackView.leadingAnchor.constraint(equalTo: specsContainerView.leadingAnchor, constant: 8),
            specsStackView.trailingAnchor.constraint(equalTo: specsContainerView.trailingAnchor, constant: -8),
            specsStackView.bottomAnchor.constraint(equalTo: specsContainerView.bottomAnchor, constant: -8),
            
            performanceStackView.topAnchor.constraint(equalTo: performanceContainerView.topAnchor, constant: 8),
            performanceStackView.leadingAnchor.constraint(equalTo: performanceContainerView.leadingAnchor, constant: 8),
            performanceStackView.trailingAnchor.constraint(equalTo: performanceContainerView.trailingAnchor, constant: -8),
            performanceStackView.bottomAnchor.constraint(equalTo: performanceContainerView.bottomAnchor, constant: -8),
            
            statsStackView.topAnchor.constraint(equalTo: statsContainerView.topAnchor, constant: 8),
            statsStackView.leadingAnchor.constraint(equalTo: statsContainerView.leadingAnchor, constant: 8),
            statsStackView.trailingAnchor.constraint(equalTo: statsContainerView.trailingAnchor, constant: -8),
            statsStackView.bottomAnchor.constraint(equalTo: statsContainerView.bottomAnchor, constant: -8)
            
        ])
        
    }
    
}
