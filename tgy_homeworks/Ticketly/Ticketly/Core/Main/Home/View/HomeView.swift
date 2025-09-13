//
//  HomeView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 11.09.2025.
//

import UIKit

protocol HomeViewDelegate: AnyObject {
    func didFinishBooking(
        tripType: TripType?,
        departure: String?,
        destination: String?,
        departDate: Date?,
        returnDate: Date?
    )
}

class HomeView: UIView {
    
    weak var delegate: HomeViewDelegate?
    
    private let backgroundColoredView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .accent
        view.layer.cornerRadius = 20
        return view
    }()
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(resource: .appWhiteLogo)
        imageView.contentMode = .scaleAspectFill
        return imageView
    }()
    
    private let circularProfileImage: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(resource: .profilePicture)
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 25
        imageView.layer.borderWidth = 2
        imageView.layer.borderColor = UIColor.customOrange.cgColor
        return imageView
    }()
    
    private let logoAndProfileImageStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    private let greetingLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Welcome back, Muharrem"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .white.withAlphaComponent(0.75)
        label.numberOfLines = 0
        label.textAlignment = .left
        return label
    }()
    
    private let questionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Where do you want to go?"
        label.font = .boldSystemFont(ofSize: 24)
        label.textColor = .white
        label.numberOfLines = 0
        label.textAlignment = .left
        return label
    }()
    
    private let greetingStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.spacing = 8
        return stackView
    }()
    
    private let tripCardView = TripCardComponentView()
    
    private let yourTicketsLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Your Tickets"
        label.font = .systemFont(ofSize: 16,weight: .semibold)
        label.textColor = .accent
        label.numberOfLines = 0
        label.textAlignment = .left
        return label
    }()
    
    private let emptyTicketsView = EmptyTicketsComponentView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        setUpDelegates()
                
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension HomeView: TripCardComponentViewDelegate {
    
    func didTapBookNowButton(
        tripType: TripType?,
        departure: String?,
        destination: String?,
        departDate: Date?,
        returnDate: Date?
    ) {
        
        delegate?.didFinishBooking(
            tripType: tripType,
            departure: departure,
            destination: destination,
            departDate: departDate,
            returnDate: returnDate
        )
    }
        
}

private extension HomeView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white.withAlphaComponent(0.97)
        
        addSubViews(
            backgroundColoredView,
            logoAndProfileImageStackView,
            greetingStackView,
            tripCardView,
            yourTicketsLabel,
            emptyTicketsView
        )
        
        logoAndProfileImageStackView.addArrangedSubview(logoImageView)
        logoAndProfileImageStackView.addArrangedSubview(circularProfileImage)
        
        greetingStackView.addArrangedSubview(greetingLabel)
        greetingStackView.addArrangedSubview(questionLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            backgroundColoredView.topAnchor.constraint(equalTo: topAnchor),
            backgroundColoredView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundColoredView.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundColoredView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.5),
            
            logoAndProfileImageStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor,constant: -16),
            logoAndProfileImageStackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            logoAndProfileImageStackView.trailingAnchor.constraint(equalTo: trailingAnchor,constant: -16),
            
            logoImageView.leadingAnchor.constraint(equalTo: logoAndProfileImageStackView.leadingAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 150),
            logoImageView.heightAnchor.constraint(equalToConstant: 70),
            
            circularProfileImage.widthAnchor.constraint(equalToConstant: 50),
            circularProfileImage.heightAnchor.constraint(equalTo: circularProfileImage.widthAnchor),
            circularProfileImage.trailingAnchor.constraint(equalTo: logoAndProfileImageStackView.trailingAnchor),
            
            greetingStackView.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 16),
            greetingStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            greetingStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            tripCardView.topAnchor.constraint(equalTo: greetingStackView.bottomAnchor, constant: 24),
            tripCardView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            tripCardView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            yourTicketsLabel.topAnchor.constraint(equalTo: tripCardView.bottomAnchor, constant: 24),
            yourTicketsLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            yourTicketsLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            emptyTicketsView.topAnchor.constraint(equalTo: yourTicketsLabel.bottomAnchor, constant: 16),
            emptyTicketsView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            emptyTicketsView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            emptyTicketsView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            
        ])
        
    }
    
    func setUpDelegates() {
        
        tripCardView.delegate = self
        
    }
    
}
