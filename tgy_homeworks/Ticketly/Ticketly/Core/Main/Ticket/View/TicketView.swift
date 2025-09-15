//
//  TicketView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 15.09.2025.
//

import UIKit

protocol TicketViewDelegate: AnyObject {
    func didSaveTicketButtonTapped(
        _ view: TicketView
    )
}

class TicketView: UIView {
    
    weak var delegate: TicketViewDelegate?
    
    private let coloredHeaderView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .accent
        view.layer.cornerRadius = 20
        return view
    }()
    
    private let appIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(resource: .appWhiteLogo)
        imageView.contentMode = .scaleAspectFill
        return imageView
    }()
        
    private let successIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        let config = UIImage.SymbolConfiguration(pointSize: 50, weight: .medium)
        imageView.image = UIImage(systemName: "checkmark.seal.fill", withConfiguration: config)
        imageView.tintColor = .customOrange
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Congratulations!"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textColor = .accent
        label.textAlignment = .center
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Your tickets have been successfully created."
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        return label
    }()
    
    private let ticketsCollectionView: UICollectionView
    
    private let pageControl: UIPageControl = {
        let pageControl = UIPageControl()
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        pageControl.currentPage = 0
        pageControl.currentPageIndicatorTintColor = .accent
        pageControl.pageIndicatorTintColor = .systemGray4
        pageControl.isUserInteractionEnabled = false
        return pageControl
    }()
    
    private let saveTicketsButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.titleAlignment = .center
        config.baseBackgroundColor = .accent
        config.baseForegroundColor = .white
        config.cornerStyle = .capsule
        config.title = "Save Your Tickets"
        config.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 32, bottom: 14, trailing: 32)
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var container = incoming
            container.font = UIFont.boldSystemFont(ofSize: 18)
            return container
        }
        
        let button = UIButton(configuration: config, primaryAction: nil)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private var tripInfo: TripModel?

    override init(frame: CGRect) {
        
        let layout = UICollectionViewFlowLayout()
        self.ticketsCollectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        setUpDelegates()
        configureCollectionView()
        addActions()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension TicketView {
    
    func configure(with viewModel: MainSharedViewModel) {
        
        self.tripInfo = viewModel.tripInformation
        
        pageControl.numberOfPages = tripInfo?.passengers?.count ?? 0
        
        saveTicketsButton.setTitle(viewModel.saveTicketButtonTitle, for: .normal)
        
        ticketsCollectionView.reloadData()
        
    }
    
}

extension TicketView: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        tripInfo?.passengers?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: TicketCollectionViewCell.identifier,
            for: indexPath
        ) as? TicketCollectionViewCell else {
            return UICollectionViewCell()
        }
        
        if let passenger = tripInfo?.passengers?[indexPath.row], let tripInfo {
            
            cell.configure(with: passenger, tripInfo: tripInfo)
            
        }
        
        return cell
        
    }

}

private extension TicketView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white.withAlphaComponent(0.97)
        
        addSubViews(
            coloredHeaderView,
            appIconImageView,
            successIconImageView,
            titleLabel,
            subtitleLabel,
            ticketsCollectionView,
            pageControl,
            saveTicketsButton
        )
                
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            coloredHeaderView.topAnchor.constraint(equalTo: topAnchor),
            coloredHeaderView.leadingAnchor.constraint(equalTo: leadingAnchor),
            coloredHeaderView.trailingAnchor.constraint(equalTo: trailingAnchor),
            coloredHeaderView.bottomAnchor.constraint(equalTo: appIconImageView.bottomAnchor, constant: 8),
            
            appIconImageView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            appIconImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            appIconImageView.widthAnchor.constraint(equalToConstant: 200),
            appIconImageView.heightAnchor.constraint(equalToConstant: 50),
            
            successIconImageView.topAnchor.constraint(equalTo: coloredHeaderView.bottomAnchor, constant: 16),
            successIconImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            titleLabel.topAnchor.constraint(equalTo: successIconImageView.bottomAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            subtitleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            ticketsCollectionView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor),
            ticketsCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            ticketsCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            ticketsCollectionView.bottomAnchor.constraint(equalTo: pageControl.topAnchor),
            
            pageControl.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            pageControl.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            pageControl.bottomAnchor.constraint(equalTo: saveTicketsButton.topAnchor, constant: -4),
            
            saveTicketsButton.leadingAnchor.constraint(equalTo: leadingAnchor,constant: 16),
            saveTicketsButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            saveTicketsButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            saveTicketsButton.heightAnchor.constraint(equalToConstant: 48)
            
        ])
        
    }
    
    func setUpDelegates() {
        
        ticketsCollectionView.delegate = self
        ticketsCollectionView.dataSource = self
        
    }
    
    func configureCollectionView() {
        
        ticketsCollectionView.collectionViewLayout = createLayout()
        
        ticketsCollectionView.translatesAutoresizingMaskIntoConstraints = false
        ticketsCollectionView.register(TicketCollectionViewCell.self, forCellWithReuseIdentifier: TicketCollectionViewCell.identifier)
        ticketsCollectionView.backgroundColor = .clear
        ticketsCollectionView.showsHorizontalScrollIndicator = false
    }
    
    func createLayout() -> UICollectionViewLayout {
        
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .fractionalHeight(1.0)
        )
        
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(0.85),
            heightDimension: .fractionalHeight(1.0)
        )
        
        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: groupSize,
            subitems: [item]
        )
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .groupPagingCentered
        section.interGroupSpacing = 16
        
        section.visibleItemsInvalidationHandler = { [weak self] (items, offset, env) in
            guard let self = self else { return }
            let currentPage = Int(round(offset.x / self.bounds.width))
            self.pageControl.currentPage = currentPage
        }
        
        return UICollectionViewCompositionalLayout(section: section)
    }
    
    func addActions() {
        
        saveTicketsButton.addTarget(
            self,
            action: #selector(didSaveTicketsButtonTapped),
            for: .touchUpInside
        )
        
    }
    
    @objc func didSaveTicketsButtonTapped() {
        delegate?.didSaveTicketButtonTapped(self)
    }

}
