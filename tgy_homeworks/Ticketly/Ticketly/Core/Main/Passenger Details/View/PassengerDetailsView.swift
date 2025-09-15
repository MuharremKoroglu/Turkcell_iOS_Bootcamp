//
//  PassengerDetailView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import UIKit

protocol PassengerDetailsViewDelegate: AnyObject {
    func didFilledPassengerDetails(
        passengers: [PassengerModel]?
    )
    func didContinueButtonTapped()
}

class PassengerDetailsView: UIView {
    
    weak var delegate: PassengerDetailsViewDelegate?

    private let coloredHeaderView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .accent
        view.layer.cornerRadius = 20
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Enter Passenger Details"
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 0
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Let’s meet everyone joining the journey"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .white.withAlphaComponent(0.8)
        label.numberOfLines = 0
        return label
    }()
    
    private let headerStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.alignment = .leading
        return stackView
    }()
    
    private let busCompanyName: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textColor = .white
        return label
    }()
    
    private let reservedSeatNumberLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let seatsInfoStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.alignment = .center
        return stackView
    }()
    
    private let passengersInfoTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(PassengerDetailsTableViewCell.self, forCellReuseIdentifier: PassengerDetailsTableViewCell.identifier)
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        return tableView
    }()
    
    private let continueButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.titleAlignment = .center
        config.baseBackgroundColor = .accent
        config.baseForegroundColor = .white
        config.cornerStyle = .capsule
        config.title = "Continue"
        config.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 32, bottom: 14, trailing: 32)
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var container = incoming
            container.font = UIFont.boldSystemFont(ofSize: 18)
            return container
        }
        
        let button = UIButton(configuration: config, primaryAction: nil)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.isEnabled = false
        return button
    }()
    
    private var tripInformation: TripModel?
    private var passengerData: [IndexPath: PassengerModel] = [:]
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        setUpDelegates()
        addActions()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

}

extension PassengerDetailsView {
    
    func configure(with viewModel: MainSharedViewModel?) {
        self.tripInformation = viewModel?.tripInformation
        busCompanyName.text = tripInformation?.bus?.companyName
        reservedSeatNumberLabel.text = viewModel?.reservedSeatsText
    }
    
}

extension PassengerDetailsView: PassengerDetailsTableViewCellDelegate {
    
    func didUpdatePassengerDetails(
        _ cell: PassengerDetailsTableViewCell,
        passenger: PassengerModel?,
        isValid: Bool
    ) {
        
        guard let indexPath = passengersInfoTableView.indexPath(for: cell) else {
            return
        }
        
        if isValid, let passenger = passenger {
            passengerData[indexPath] = passenger
        } else {
            passengerData.removeValue(forKey: indexPath)
        }
        
        let requiredCount = tripInformation?.selectedSeats?.count ?? 0
        let allFormsAreValid = passengerData.count == requiredCount
        
        continueButton.isEnabled = allFormsAreValid
        
        let finalPassengers = allFormsAreValid ? Array(passengerData.values) : nil
        delegate?.didFilledPassengerDetails(passengers: finalPassengers)
    }
    
}

extension PassengerDetailsView: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tripInformation?.selectedSeats?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = passengersInfoTableView.dequeueReusableCell(
            withIdentifier: PassengerDetailsTableViewCell.identifier,
            for: indexPath
        ) as? PassengerDetailsTableViewCell,
              let seats = tripInformation?.selectedSeats else {
            return UITableViewCell()
        }
        
        let sortedSeats = Array(seats).sorted(by: {$0.number < $1.number})
        cell.delegate = self
        cell.configure(with: sortedSeats[indexPath.row])
        return cell
    }
    
}

private extension PassengerDetailsView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white.withAlphaComponent(0.97)
        
        addSubViews(
            coloredHeaderView,
            headerStackView,
            seatsInfoStackView,
            passengersInfoTableView,
            continueButton
        )
        
        headerStackView.addArrangedSubview(titleLabel)
        headerStackView.addArrangedSubview(subtitleLabel)
        
        seatsInfoStackView.addArrangedSubview(busCompanyName)
        seatsInfoStackView.addArrangedSubview(reservedSeatNumberLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            coloredHeaderView.topAnchor.constraint(equalTo: topAnchor),
            coloredHeaderView.leadingAnchor.constraint(equalTo: leadingAnchor),
            coloredHeaderView.trailingAnchor.constraint(equalTo: trailingAnchor),
            coloredHeaderView.bottomAnchor.constraint(equalTo: seatsInfoStackView.bottomAnchor, constant: 24),
            
            headerStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 4),
            headerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            headerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            seatsInfoStackView.topAnchor.constraint(equalTo: headerStackView.bottomAnchor, constant: 24),
            seatsInfoStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            seatsInfoStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            passengersInfoTableView.topAnchor.constraint(equalTo: coloredHeaderView.bottomAnchor, constant: 8),
            passengersInfoTableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            passengersInfoTableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            passengersInfoTableView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -85),
            
            continueButton.leadingAnchor.constraint(equalTo: leadingAnchor,constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            continueButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            continueButton.heightAnchor.constraint(equalToConstant: 48)
            
        ])
        
    }
    
    func setUpDelegates() {
        
        passengersInfoTableView.delegate = self
        passengersInfoTableView.dataSource = self
        
    }
    
    func addActions() {
        
        continueButton.addTarget(
            self,
            action: #selector(didContinueButtonTapped),
            for: .touchUpInside
        )
        
    }
    
    @objc func didContinueButtonTapped() {
        delegate?.didContinueButtonTapped()
    }
    
}


