//
//  BusSelectionView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import UIKit

protocol BusSelectionViewDelegate: AnyObject {
    func didSelectBus(bus: BusModel?)
}

class BusSelectionView: UIView {
    
    weak var delegate: BusSelectionViewDelegate?
    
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
        label.text = "Choose Your Bus"
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 0
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Select the perfect bus for your journey"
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
    
    private let departureLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textColor = .white
        return label
    }()
    
    private let departAndReturnLocationSeperatorImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.tintColor = .white
        return imageView
    }()
    
    private let destinationLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textColor = .white
        return label
    }()
    
    private let departureAndDestinationStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
        return stackView
    }()
    
    private let departureDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let returnDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textColor = .white
        label.isHidden = true
        return label
    }()
    
    private let departAndReturnDateStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        return stackView
    }()
    
    private let tripInfoHeaderStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.alignment = .center
        return stackView
    }()
    
    private let busesTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(BusTableViewCell.self, forCellReuseIdentifier: BusTableViewCell.identifier)
        tableView.backgroundColor = .white.withAlphaComponent(0.97)
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.backgroundColor = .clear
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
        
    private var buses: [BusModel] = Constants.buses
    private var selectedBus: BusModel?
    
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

extension BusSelectionView {
    
    func configure(with viewModel: MainSharedViewModel) {
        
        departureLabel.text = viewModel.tripInformation.departure
        destinationLabel.text = viewModel.tripInformation.destination
        departureDateLabel.text = viewModel.formattedDepartureDateForBusSelection
            
        if viewModel.tripInformation.type == .oneWay {
            
            departAndReturnLocationSeperatorImageView.image = UIImage(systemName: "arrow.right")
            
        } else {
            
            departAndReturnLocationSeperatorImageView.image = UIImage(systemName: "arrow.left.arrow.right")
            returnDateLabel.isHidden = false
            returnDateLabel.text = " - \(viewModel.formattedReturnDateForBusSelection)"
            
        }
        
        busesTableView.reloadData()
    
    }
    
}

extension BusSelectionView: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        buses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: BusTableViewCell.identifier,
            for: indexPath
        ) as? BusTableViewCell else {
            return UITableViewCell()
        }
        
        let bus = buses[indexPath.row]
        cell.configure(with: bus)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let bus = buses[indexPath.row]
        selectedBus = bus
        continueButton.isEnabled = true
        
    }
    
}

private extension BusSelectionView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white.withAlphaComponent(0.97)
        
        addSubViews(
            coloredHeaderView,
            headerStackView,
            tripInfoHeaderStackView,
            busesTableView,
            continueButton
        )
        
        headerStackView.addArrangedSubview(titleLabel)
        headerStackView.addArrangedSubview(subtitleLabel)
        
        departureAndDestinationStackView.addArrangedSubview(departureLabel)
        departureAndDestinationStackView.addArrangedSubview(departAndReturnLocationSeperatorImageView)
        departureAndDestinationStackView.addArrangedSubview(destinationLabel)
        
        departAndReturnDateStackView.addArrangedSubview(departureDateLabel)
        departAndReturnDateStackView.addArrangedSubview(returnDateLabel)
                
        tripInfoHeaderStackView.addArrangedSubview(departureAndDestinationStackView)
        tripInfoHeaderStackView.addArrangedSubview(departAndReturnDateStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            coloredHeaderView.topAnchor.constraint(equalTo: topAnchor),
            coloredHeaderView.leadingAnchor.constraint(equalTo: leadingAnchor),
            coloredHeaderView.trailingAnchor.constraint(equalTo: trailingAnchor),
            coloredHeaderView.bottomAnchor.constraint(equalTo: tripInfoHeaderStackView.bottomAnchor, constant: 24),
            
            headerStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 4),
            headerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            headerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
                        
            tripInfoHeaderStackView.topAnchor.constraint(equalTo: headerStackView.bottomAnchor, constant: 24),
            tripInfoHeaderStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            tripInfoHeaderStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            busesTableView.topAnchor.constraint(equalTo: tripInfoHeaderStackView.bottomAnchor, constant: 32),
            busesTableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            busesTableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            busesTableView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -85),
            
            continueButton.leadingAnchor.constraint(equalTo: leadingAnchor,constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            continueButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            continueButton.heightAnchor.constraint(equalToConstant: 48)
            
        ])
        
    }
    
    func setUpDelegates() {
        
        busesTableView.delegate = self
        busesTableView.dataSource = self
        
    }
    
    func addActions() {
        
        continueButton.addTarget(
            self,
            action: #selector(didContinueButtonTapped),
            for: .touchUpInside
        )
        
    }
    
    @objc func didContinueButtonTapped() {
        
        delegate?.didSelectBus(bus: selectedBus)
        
    }
    
    
}
