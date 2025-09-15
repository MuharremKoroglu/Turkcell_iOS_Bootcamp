//
//  TicketCollectionViewCell.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 15.09.2025.
//

import UIKit

class TicketCollectionViewCell: UICollectionViewCell {
    
    static let identifier = "TicketCollectionViewCell"
        
    private let cardView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 24
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.08
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 20
        return view
    }()
    
    private let companyLogoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let passengerNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 22, weight: .semibold)
        label.textColor = .label
        return label
    }()
    
    private let departureLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textColor = .label
        return label
    }()
    
    private let arrowIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "arrow.right")
        imageView.tintColor = .systemGray
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let destinationLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textColor = .label
        label.textAlignment = .right
        return label
    }()
    
    private let departureDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .systemGray
        label.text = "DEPARTURE"
        label.textAlignment = .left
        return label
    }()
    
    private let departureDateValueLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .black
        label.textAlignment = .left
        return label
    }()
    
    private let departureDateStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.alignment = .leading
        return stackView
    }()
    
    private let returnDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .systemGray
        label.text = "RETURN"
        label.textAlignment = .right
        return label
    }()
    
    private let returnDateValueLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .black
        label.textAlignment = .right
        return label
    }()
    
    private let returnDateStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.alignment = .trailing
        return stackView
    }()
    
    private let departureAndReturnDateStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private let timeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .systemGray
        label.text = "TIME"
        label.textAlignment = .center
        return label
    }()
    
    private let timeValueLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .black
        label.textAlignment = .center
        return label
    }()
    
    private let timeStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.alignment = .leading
        return stackView
    }()
    
    private let seatLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .systemGray
        label.text = "SEAT"
        label.textAlignment = .right
        return label
    }()
    
    private let seatValueLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .black
        label.textAlignment = .right
        return label
    }()
    
    private let seatStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.alignment = .trailing
        return stackView
    }()
    
    private let timeAndSeatStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private let tripInfoStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 16
        return stackView
    }()
    
    private let separatorView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        DispatchQueue.main.async {
            let shapeLayer = CAShapeLayer()
            shapeLayer.strokeColor = UIColor.systemGray4.cgColor
            shapeLayer.lineWidth = 2
            shapeLayer.lineDashPattern = [8, 6]
            let path = CGMutablePath()
            path.addLines(between: [CGPoint.zero, CGPoint(x: view.bounds.width, y: 0)])
            shapeLayer.path = path
            view.layer.addSublayer(shapeLayer)
        }
        return view
    }()
    
    private let barcodeImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        return imageView
    }()
        
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpViews()
        setUpConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension TicketCollectionViewCell {
    
    func configure(with passenger: PassengerModel, tripInfo: TripModel) {
        
        companyLogoImageView.image = UIImage(named: tripInfo.bus?.companyLogo ?? "")
        passengerNameLabel.text = "\(passenger.name) \(passenger.surname)"
        departureLabel.text = tripInfo.departure?.prefix(3).uppercased()
        destinationLabel.text = tripInfo.destination?.prefix(3).uppercased()
        departureDateValueLabel.text = DateFormatter.shortFormatDate.string(from: tripInfo.departureDate ?? Date())
        
        if tripInfo.type == .roundTrip, let returnDate = tripInfo.returnDate {
            
            arrowIconImageView.image = UIImage(systemName: "arrow.left.arrow.right")
            returnDateValueLabel.text = DateFormatter.shortFormatDate.string(from: returnDate)
            returnDateLabel.isHidden = false
            returnDateValueLabel.isHidden = false
            
        } else {
            
            arrowIconImageView.image = UIImage(systemName: "arrow.right")
            returnDateLabel.isHidden = true
            returnDateValueLabel.isHidden = true
            
        }
        
        timeValueLabel.text = tripInfo.bus?.departureTime
        seatValueLabel.text = "\(passenger.seatNumber)"
        
        let uniqueTicketID = "PNR-\(passenger.idNumber.suffix(4))-\(passenger.seatNumber)"
        barcodeImageView.image = generateBarcode(from: uniqueTicketID)
    
    }
    
}


private extension TicketCollectionViewCell {
    
    func setUpViews() {
        
        contentView.addSubview(
            cardView
        )
        
        cardView.addSubViews(
            companyLogoImageView,
            passengerNameLabel,
            departureLabel,
            arrowIconImageView,
            destinationLabel,
            tripInfoStackView,
            separatorView,
            barcodeImageView
        )
        
        departureDateStackView.addArrangedSubview(departureDateLabel)
        departureDateStackView.addArrangedSubview(departureDateValueLabel)
        
        returnDateStackView.addArrangedSubview(returnDateLabel)
        returnDateStackView.addArrangedSubview(returnDateValueLabel)
        
        departureAndReturnDateStackView.addArrangedSubview(departureDateStackView)
        departureAndReturnDateStackView.addArrangedSubview(returnDateStackView)
        
        timeStackView.addArrangedSubview(timeLabel)
        timeStackView.addArrangedSubview(timeValueLabel)

        seatStackView.addArrangedSubview(seatLabel)
        seatStackView.addArrangedSubview(seatValueLabel)
        
        timeAndSeatStackView.addArrangedSubview(timeStackView)
        timeAndSeatStackView.addArrangedSubview(seatStackView)
        
        tripInfoStackView.addArrangedSubview(departureAndReturnDateStackView)
        tripInfoStackView.addArrangedSubview(timeAndSeatStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            companyLogoImageView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 32),
            companyLogoImageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 32),
            companyLogoImageView.widthAnchor.constraint(equalToConstant: 100),
            companyLogoImageView.heightAnchor.constraint(equalToConstant: 50),
            
            passengerNameLabel.topAnchor.constraint(equalTo: companyLogoImageView.bottomAnchor, constant: 4),
            passengerNameLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 32),
            passengerNameLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -32),
            
            departureLabel.topAnchor.constraint(equalTo: passengerNameLabel.bottomAnchor, constant: 8),
            departureLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 32),
            
            destinationLabel.centerYAnchor.constraint(equalTo: departureLabel.centerYAnchor),
            destinationLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -32),
            
            arrowIconImageView.centerYAnchor.constraint(equalTo: departureLabel.centerYAnchor),
            arrowIconImageView.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            
            tripInfoStackView.topAnchor.constraint(equalTo: departureLabel.bottomAnchor, constant: 12),
            tripInfoStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 32),
            tripInfoStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -32),
            
            separatorView.topAnchor.constraint(equalTo: tripInfoStackView.bottomAnchor, constant: 24),
            separatorView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 32),
            separatorView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -32),
            separatorView.heightAnchor.constraint(equalToConstant: 2),

            barcodeImageView.topAnchor.constraint(equalTo: separatorView.bottomAnchor, constant: 24),
            barcodeImageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 32),
            barcodeImageView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -32),
            barcodeImageView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -32),
            barcodeImageView.heightAnchor.constraint(equalToConstant: 70),
        ])
        
    }
    
    func generateBarcode(from string: String) -> UIImage? {
        let data = string.data(using: .ascii)
        
        if let filter = CIFilter(name: "CICode128BarcodeGenerator") {
            filter.setValue(data, forKey: "inputMessage")
            let transform = CGAffineTransform(scaleX: 3, y: 3)
            
            if let output = filter.outputImage?.transformed(by: transform) {
                return UIImage(ciImage: output)
            }
        }
        return nil
    }

}
