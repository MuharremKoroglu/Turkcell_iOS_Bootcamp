//
//  SeatSelectionView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import UIKit

protocol SeatSelectionViewDelegate: AnyObject {
    func didSelectedSeatsAndCountedPrice (
        selectedSeats: Set<SeatModel>?,
        totalPrice: Int?
    )
}

class SeatSelectionView: UIView {
    
    weak var delegate: SeatSelectionViewDelegate?
    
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
        label.text = "Choose Your Seat"
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 0
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Reserve the perfect place for your journey"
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
    
    private let busCompanyNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textColor = .white
        return label
    }()
    
    private let departureTimeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .bold)
        label.textColor = .white
        return label
        
    }()
    
    private let arrivalTimeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .bold)
        label.textColor = .white
        return label
    }()
    
    private let departureAndArrivalTimeStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        return stackView
    }()
    
    private let busInfoHeaderStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 8
        return stackView
    }()
    
    private let selectedIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "circle.fill")
        imageView.tintColor = .customOrange
        return imageView
    }()
    
    private let selectedLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Selected"
        label.font = .systemFont(ofSize: 10, weight: .regular)
        return label
    }()
    
    private let selectedStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 3
        return stackView
    }()
    
    private let emptyIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "circle")
        imageView.tintColor = .customOrange
        return imageView
    }()
    
    private let emptyLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Empty"
        label.font = .systemFont(ofSize: 10, weight: .regular)
        return label
    }()
    
    private let emptyStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 3
        return stackView
    }()
    
    private let occupiedMenIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "circle.fill")
        imageView.tintColor = .systemBlue
        return imageView
    }()
    
    private let occupiedMenLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Occupied (Man)"
        label.font = .systemFont(ofSize: 10, weight: .regular)
        return label
    }()
    
    private let occupiedMenStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 3
        return stackView
    }()
    
    private let occupiedWomanIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "circle.fill")
        imageView.tintColor = .systemPink
        return imageView
    }()
    
    private let occupiedWomanLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Occupied (Woman)"
        label.font = .systemFont(ofSize: 10, weight: .regular)
        return label
    }()
    
    private let occupiedWomanStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 3
        return stackView
    }()
    
    private let seatStatusStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    private let busScrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        return scrollView
    }()
    
    private let steeringWheelImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "steeringwheel")
        imageView.tintColor = .darkGray
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let busFrameView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemGray6
        view.layer.cornerRadius = 20
        view.layer.borderWidth = 2
        view.layer.borderColor = UIColor.darkGray.cgColor
        return view
    }()
    
    private var seatsCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 10
        layout.minimumLineSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 10, left: 20, bottom: 10, right: 20)
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.register(SeatSelectionCollectionViewCell.self, forCellWithReuseIdentifier: SeatSelectionCollectionViewCell.identifier)
        collectionView.allowsMultipleSelection = true
        return collectionView
    }()
    
    private let scrollContentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let busLayoutStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.alignment = .leading
        return stackView
    }()
    
    private let bottomCardView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 16
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: -2)
        view.layer.shadowRadius = 6
        return view
    }()

    private let selectedSeatsLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Seats: -"
        label.font = .systemFont(ofSize: 14, weight: .medium)
        return label
    }()

    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Total: $0"
        label.font = .systemFont(ofSize: 14, weight: .bold)
        label.textColor = .accent
        return label
    }()

    private let seatsAndPriceInfoStackView: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        return stack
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
    
    private var bus: BusModel?
    private var selectedSeats: Set<SeatModel> = []
    private var totalPrice: Int = 0
    private var collectionViewHeightConstraint: NSLayoutConstraint?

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

extension SeatSelectionView {
    
    func configure(with bus: BusModel?) {
        
        guard let bus = bus else { return }
        self.bus = bus
        
        busCompanyNameLabel.text = bus.companyName
        departureTimeLabel.text = bus.departureTime
        arrivalTimeLabel.text = " - \(bus.arrivalTime)"
        
        DispatchQueue.main.async {
            let contentHeight = self.seatsCollectionView.collectionViewLayout.collectionViewContentSize.height
            self.collectionViewHeightConstraint?.constant = contentHeight
        }
        
        seatsCollectionView.reloadData()
        
    }
}

extension SeatSelectionView: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return bus?.seats.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: SeatSelectionCollectionViewCell.identifier,
            for: indexPath
        ) as? SeatSelectionCollectionViewCell,
              let seat = bus?.seats[indexPath.item] else {
            return UICollectionViewCell()
        }
        
        cell.configure(with: seat)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        guard let bus = bus else { return .zero }
        
        let padding: CGFloat = 40
        let spacing: CGFloat = 10 * CGFloat(bus.type.numberOfColumns - 1)
        let availableWidth = collectionView.frame.width - padding - spacing
        let itemWidth = availableWidth / CGFloat(bus.type.numberOfColumns)
        
        return CGSize(width: itemWidth, height: itemWidth)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        guard let bus = self.bus else { return }
        
        selectedSeats.insert(bus.seats[indexPath.row])
        totalPrice += bus.price
        
        updateSeatsEnabledState()
        updateContinueButtonDisabledState()
        updateInfoLabels()
    }
    
    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
        
        guard let bus = self.bus else { return }
        
        selectedSeats.remove(bus.seats[indexPath.row])
        totalPrice -= bus.price
        
        updateSeatsEnabledState()
        updateContinueButtonDisabledState()
        updateInfoLabels()
    }
    
    func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        
        let selectedCount = collectionView.indexPathsForSelectedItems?.count ?? 0
        
        if selectedCount >= 5 {
            return false
        }
        
        guard let seat = bus?.seats[indexPath.item] else {
            return false
        }
                        
        return !seat.isTaken && !seat.isHall
    }
    
}

private extension SeatSelectionView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white.withAlphaComponent(0.97)
        
        addSubViews(
            coloredHeaderView,
            headerStackView,
            busInfoHeaderStackView,
            seatStatusStackView,
            busScrollView,
            bottomCardView
        )
        
        headerStackView.addArrangedSubview(titleLabel)
        headerStackView.addArrangedSubview(subtitleLabel)
        
        busScrollView.addSubview(scrollContentView)
        scrollContentView.addSubview(steeringWheelImageView)
        scrollContentView.addSubview(busFrameView)
        busFrameView.addSubview(seatsCollectionView)
        
        departureAndArrivalTimeStackView.addArrangedSubview(departureTimeLabel)
        departureAndArrivalTimeStackView.addArrangedSubview(arrivalTimeLabel)
        
        busInfoHeaderStackView.addArrangedSubview(busCompanyNameLabel)
        busInfoHeaderStackView.addArrangedSubview(departureAndArrivalTimeStackView)
        
        selectedStackView.addArrangedSubview(selectedIconImageView)
        selectedStackView.addArrangedSubview(selectedLabel)
        
        emptyStackView.addArrangedSubview(emptyIconImageView)
        emptyStackView.addArrangedSubview(emptyLabel)
        
        occupiedMenStackView.addArrangedSubview(occupiedMenIconImageView)
        occupiedMenStackView.addArrangedSubview(occupiedMenLabel)
        
        occupiedWomanStackView.addArrangedSubview(occupiedWomanIconImageView)
        occupiedWomanStackView.addArrangedSubview(occupiedWomanLabel)
        
        seatStatusStackView.addArrangedSubview(selectedStackView)
        seatStatusStackView.addArrangedSubview(emptyStackView)
        seatStatusStackView.addArrangedSubview(occupiedMenStackView)
        seatStatusStackView.addArrangedSubview(occupiedWomanStackView)
        
        bottomCardView.addSubViews(
            seatsAndPriceInfoStackView,
            continueButton
        )

        seatsAndPriceInfoStackView.addArrangedSubview(selectedSeatsLabel)
        seatsAndPriceInfoStackView.addArrangedSubview(totalPriceLabel)
        
    }
    
    func setUpConstraints() {
        NSLayoutConstraint.activate([

            coloredHeaderView.topAnchor.constraint(equalTo: topAnchor),
            coloredHeaderView.leadingAnchor.constraint(equalTo: leadingAnchor),
            coloredHeaderView.trailingAnchor.constraint(equalTo: trailingAnchor),
            coloredHeaderView.bottomAnchor.constraint(equalTo: busInfoHeaderStackView.bottomAnchor, constant: 24),
            
            headerStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 4),
            headerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            headerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            busInfoHeaderStackView.topAnchor.constraint(equalTo: headerStackView.bottomAnchor, constant: 24),
            busInfoHeaderStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            busInfoHeaderStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            seatStatusStackView.topAnchor.constraint(equalTo: coloredHeaderView.bottomAnchor, constant: 8),
            seatStatusStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            seatStatusStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            busScrollView.topAnchor.constraint(equalTo: seatStatusStackView.bottomAnchor, constant: 10),
            busScrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            busScrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            busScrollView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            
            scrollContentView.topAnchor.constraint(equalTo: busScrollView.contentLayoutGuide.topAnchor),
            scrollContentView.bottomAnchor.constraint(equalTo: busScrollView.contentLayoutGuide.bottomAnchor, constant: -90),
            scrollContentView.leadingAnchor.constraint(equalTo: busScrollView.contentLayoutGuide.leadingAnchor),
            scrollContentView.trailingAnchor.constraint(equalTo: busScrollView.contentLayoutGuide.trailingAnchor),
            scrollContentView.widthAnchor.constraint(equalTo: busScrollView.frameLayoutGuide.widthAnchor),
            
            steeringWheelImageView.topAnchor.constraint(equalTo: scrollContentView.topAnchor, constant: 10),
            steeringWheelImageView.leadingAnchor.constraint(equalTo: scrollContentView.leadingAnchor, constant: 47),
            steeringWheelImageView.widthAnchor.constraint(equalToConstant: 40),
            steeringWheelImageView.heightAnchor.constraint(equalToConstant: 40),
            
            busFrameView.topAnchor.constraint(equalTo: steeringWheelImageView.bottomAnchor, constant: 10),
            busFrameView.leadingAnchor.constraint(equalTo: scrollContentView.leadingAnchor, constant: 20),
            busFrameView.trailingAnchor.constraint(equalTo: scrollContentView.trailingAnchor, constant: -20),
            busFrameView.bottomAnchor.constraint(equalTo: scrollContentView.bottomAnchor, constant: -20),
            
            seatsCollectionView.topAnchor.constraint(equalTo: busFrameView.topAnchor),
            seatsCollectionView.leadingAnchor.constraint(equalTo: busFrameView.leadingAnchor),
            seatsCollectionView.trailingAnchor.constraint(equalTo: busFrameView.trailingAnchor),
            seatsCollectionView.bottomAnchor.constraint(equalTo: busFrameView.bottomAnchor),
            
            bottomCardView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            bottomCardView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            bottomCardView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),

            seatsAndPriceInfoStackView.topAnchor.constraint(equalTo: bottomCardView.topAnchor, constant: 12),
            seatsAndPriceInfoStackView.leadingAnchor.constraint(equalTo: bottomCardView.leadingAnchor, constant: 16),
            seatsAndPriceInfoStackView.trailingAnchor.constraint(equalTo: bottomCardView.trailingAnchor, constant: -16),

            continueButton.topAnchor.constraint(equalTo: seatsAndPriceInfoStackView.bottomAnchor, constant: 16),
            continueButton.leadingAnchor.constraint(equalTo: bottomCardView.leadingAnchor, constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: bottomCardView.trailingAnchor, constant: -16),
            continueButton.bottomAnchor.constraint(equalTo: bottomCardView.bottomAnchor, constant: -8),
            continueButton.heightAnchor.constraint(equalToConstant: 48)
            
        ])
        
        collectionViewHeightConstraint = seatsCollectionView.heightAnchor.constraint(equalToConstant: 1000)
        collectionViewHeightConstraint?.isActive = true
    }
    
    func setUpDelegates() {
        
        seatsCollectionView.dataSource = self
        seatsCollectionView.delegate = self
        
    }
    
    func updateSeatsEnabledState() {
        guard let bus = bus else { return }
        
        let selectedCount = seatsCollectionView.indexPathsForSelectedItems?.count ?? 0
        let isLimitReached = selectedCount >= 5
        
        for (index, seat) in bus.seats.enumerated() {
            guard !seat.isTaken && !seat.isHall else { continue }
            
            let indexPath = IndexPath(item: index, section: 0)
            
            if let cell = seatsCollectionView.cellForItem(at: indexPath) as? SeatSelectionCollectionViewCell {
                cell.setEnabled(!isLimitReached)
            }
        }
    }
    
    func updateContinueButtonDisabledState() {
        continueButton.isEnabled = !selectedSeats.isEmpty
    }
    
    func updateInfoLabels() {
        let seatNumbers = selectedSeats.map { $0.number }.sorted().map { "\($0)" }.joined(separator: ", ")
        selectedSeatsLabel.text = seatNumbers.isEmpty ? "Seats: -" : "Seats: \(seatNumbers)"
        totalPriceLabel.text = "Total: $\(totalPrice)"
    }
    
    func addActions() {
        
        continueButton.addTarget(
            self,
            action: #selector(didContinueButtonTapped),
            for: .touchUpInside
        )
        
    }
    
    @objc func didContinueButtonTapped() {
        
        delegate?.didSelectedSeatsAndCountedPrice(
            selectedSeats: selectedSeats,
            totalPrice: totalPrice
        )
        
    }
    
}
