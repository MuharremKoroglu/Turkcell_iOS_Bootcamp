//
//  BusTableViewCell.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 13.09.2025.
//

import UIKit

class BusTableViewCell: UITableViewCell {
    
    static let identifier = "BusTableViewCell"
    
    private let cardView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 16
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.08
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 12
        return view
    }()
    
    private let cardStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.distribution = .equalSpacing
        stackView.spacing = 24
        return stackView
    }()
    
    private let companyLogoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .right
        return label
    }()
    
    private let companyLogoAndPriceStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    private let departureLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Departure"
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textColor = .systemGray
        return label
    }()
    
    private let departureTimeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .black
        return label
    }()
    
    private let departureAndTimeStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 5
        return stackView
    }()
    
    private let travelTimeIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "bus.fill")
        return imageView
    }()
    
    private let travelTimeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.textColor = .accent
        return label
    }()
    
    private let travelTimeAndIconStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 5
        return stackView
    }()
    
    private let arrivalLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Arrival"
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textColor = .systemGray
        return label
    }()
    
    private let arrivalTimeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .black
        return label
    }()
    
    private let arrivalAndTimeStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 5
        return stackView
    }()
    
    private let travelTimeStackContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let travelTimeStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    private let dividerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .customOrange
        return view
    }()
    
    private let busTypeIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "carseat.right.fill")
        return imageView
    }()
    
    private let busTypeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .regular)
        label.textColor = .black
        return label
    }()
    
    private let busTypeStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 3
        return stackView
    }()
    
    private let seatsLeftLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .accent
        label.font = .systemFont(ofSize: 15, weight: .medium)
        label.textAlignment = .center
        return label
    }()
    
    private let reviewRateIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "star.fill")
        imageView.tintColor = .customOrange
        return imageView
    }()
    
    private let reviewRateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .regular)
        label.textColor = .black
        return label
    }()
        
    private let reviewRateStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 3
        return stackView
    }()
    
    private let busTypeSeatsLeftAndReviewRateStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .equalCentering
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
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        if selected {
            
            cardView.layer.borderWidth = 2
            cardView.layer.borderColor = UIColor.customOrange.cgColor
            
        } else {
            
            cardView.layer.borderWidth = 0
            cardView.layer.borderColor = UIColor.clear.cgColor
            
        }
        
    }
    
}

extension BusTableViewCell {
    
    func configure(with bus: BusModel) {
        
        companyLogoImageView.image = UIImage(named: bus.companyLogo)
        priceLabel.text = "$\(bus.price)"
        departureTimeLabel.text = bus.departureTime
        travelTimeLabel.text = bus.travelTime
        arrivalTimeLabel.text = bus.arrivalTime
        busTypeLabel.text = bus.type.title
        reviewRateLabel.text = String(format: "%.1f", bus.reviewRate)
        
        let seatsLeft = Int.random(in: 10...35)
        seatsLeftLabel.text = "\(seatsLeft) Seats Left"
        
    }
    
}

private extension BusTableViewCell {
    
    private func setUpCell() {
        
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubview(cardView)
                
        companyLogoAndPriceStackView.addArrangedSubview(companyLogoImageView)
        companyLogoAndPriceStackView.addArrangedSubview(priceLabel)
        
        departureAndTimeStackView.addArrangedSubview(departureLabel)
        departureAndTimeStackView.addArrangedSubview(departureTimeLabel)
        travelTimeAndIconStackView.addArrangedSubview(travelTimeIconImageView)
        travelTimeAndIconStackView.addArrangedSubview(travelTimeLabel)
        arrivalAndTimeStackView.addArrangedSubview(arrivalLabel)
        arrivalAndTimeStackView.addArrangedSubview(arrivalTimeLabel)
        
        travelTimeStackView.addArrangedSubview(departureAndTimeStackView)
        travelTimeStackView.addArrangedSubview(travelTimeAndIconStackView)
        travelTimeStackView.addArrangedSubview(arrivalAndTimeStackView)

        travelTimeStackContainerView.addSubview(travelTimeStackView)
        
        busTypeStackView.addArrangedSubview(busTypeIconImageView)
        busTypeStackView.addArrangedSubview(busTypeLabel)
        reviewRateStackView.addArrangedSubview(reviewRateIconImageView)
        reviewRateStackView.addArrangedSubview(reviewRateLabel)
        
        busTypeSeatsLeftAndReviewRateStackView.addArrangedSubview(busTypeStackView)
        busTypeSeatsLeftAndReviewRateStackView.addArrangedSubview(seatsLeftLabel)
        busTypeSeatsLeftAndReviewRateStackView.addArrangedSubview(reviewRateStackView)

        cardStackView.addArrangedSubview(companyLogoAndPriceStackView)
        cardStackView.addArrangedSubview(travelTimeStackContainerView)
        cardStackView.addArrangedSubview(dividerView)
        cardStackView.addArrangedSubview(busTypeSeatsLeftAndReviewRateStackView)
        
        cardView.addSubview(cardStackView)
                
    }
    
    private func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            cardStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            cardStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            cardStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            cardStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16),
            
            companyLogoImageView.widthAnchor.constraint(equalToConstant: 120),
            companyLogoImageView.heightAnchor.constraint(equalToConstant: 50),

            travelTimeStackView.topAnchor.constraint(equalTo: travelTimeStackContainerView.topAnchor),
            travelTimeStackView.leadingAnchor.constraint(equalTo: travelTimeStackContainerView.leadingAnchor, constant: 16),
            travelTimeStackView.trailingAnchor.constraint(equalTo: travelTimeStackContainerView.trailingAnchor, constant: -16),
            travelTimeStackView.bottomAnchor.constraint(equalTo: travelTimeStackContainerView.bottomAnchor),
            travelTimeStackView.centerXAnchor.constraint(equalTo: travelTimeStackContainerView.centerXAnchor),
            
            dividerView.heightAnchor.constraint(equalToConstant: 1),
            
        ])
    }
    
}
