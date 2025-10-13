//
//  HomeView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 8.10.2025.
//

import UIKit

protocol HomeViewDelegate: AnyObject {
    func didTappedAllUpcomingLaunchesButton(with upcomingLaunches: UpcomingLaunchesModel?)
    func didSelectUpcomingLaunch(with launchID: String)
}

final class HomeView: UIView {
    
    weak var delegate: HomeViewDelegate?
        
    private let background = BackgroundSharedImageView(frame: .zero)
    
    private let emptyView = EmptySharedView(frame: .zero)
    
    private let appLogoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(resource: .whiteLogo)
        return imageView
    }()
    
    private lazy var homeCollectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: createCompositionalLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        collectionView.showsVerticalScrollIndicator = false
        collectionView.backgroundColor = .clear
        collectionView.isHidden = true
        collectionView.alpha = 0
        return collectionView
    }()
    
    private let activityIndicator = LoadingSharedView(frame: .zero)
    
    private var dataSource: UICollectionViewDiffableDataSource<HomeSectionType, HomeItemType>?
    private weak var newsFooterView: SectionFooterReusableView?
    
    private var homeViewModel: HomeViewModelProtocol
    private var layoutProvider: HomeLayoutProviderProtocol
    
    init(
        frame: CGRect,
        homeViewModel: HomeViewModelProtocol,
        layoutProvider: HomeLayoutProviderProtocol
    ) {
        self.homeViewModel = homeViewModel
        self.layoutProvider = layoutProvider
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        setUpDelegates()
        setUpCellRegistration()
        setUpDataSource()
        loadData()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

extension HomeView: HomeViewModelDelegate {
    
    func didFinishedFetchingData() {
        
        updateDataSource()
        
        homeCollectionView.isHidden = false
        
        UIView.animate(withDuration: 0.4) {
            self.homeCollectionView.alpha = 1
        }
        
    }
    
    func showLoadingView() {
        activityIndicator.startAnimating()
    }
    
    func hideLoadingView() {
        activityIndicator.stopAnimating()
    }
    
    func anErrorOccurred() {
        
        emptyView.isHidden = false
        
        UIView.animate(withDuration: 0.4) {
            self.emptyView.alpha = 1
        }
        
    }
    
}

extension HomeView: SectionHeaderReusableViewDelegate {
    
    func didTappedSeeAllButton(_ view: UICollectionReusableView) {
        delegate?.didTappedAllUpcomingLaunchesButton(with: homeViewModel.upcomingLaunches)
    }

}

extension HomeView: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        guard let item = dataSource?.itemIdentifier(for: indexPath) else { return }
        
        switch item {
        case .upcomingLaunches(let upcomingLaunchModel):
            
            guard let launchID = upcomingLaunchModel.id else { return }
            
            delegate?.didSelectUpcomingLaunch(with: launchID)
            
        default:
            break
        }
        
    }
    
}

private extension HomeView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
                
        addSubViews(
            background,
            emptyView,
            appLogoImageView,
            homeCollectionView,
            activityIndicator
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            background.topAnchor.constraint(equalTo: topAnchor),
            background.leadingAnchor.constraint(equalTo: leadingAnchor),
            background.trailingAnchor.constraint(equalTo: trailingAnchor),
            background.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            appLogoImageView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            appLogoImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            appLogoImageView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.3),
            appLogoImageView.heightAnchor.constraint(equalTo: widthAnchor, multiplier: 0.15),
            
            emptyView.topAnchor.constraint(equalTo: topAnchor),
            emptyView.leadingAnchor.constraint(equalTo: leadingAnchor),
            emptyView.trailingAnchor.constraint(equalTo: trailingAnchor),
            emptyView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            homeCollectionView.topAnchor.constraint(equalTo: appLogoImageView.bottomAnchor, constant: 8),
            homeCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            homeCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            homeCollectionView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor)
            
        ])
        
    }
    
    func setUpDelegates() {
        
        homeViewModel.delegate = self

    }
    
    func setUpCellRegistration() {
        
        homeCollectionView.register(
            SectionHeaderReusableView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SectionHeaderReusableView.identifier
        )
        
        homeCollectionView.register(
            SectionFooterReusableView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter,
            withReuseIdentifier: SectionFooterReusableView.identifier
        )
        
        homeCollectionView.register(
            NewsSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: NewsSectionCollectionViewCell.identifier
        )
        
        homeCollectionView.register(
            UpcomingLaunchSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: UpcomingLaunchSectionCollectionViewCell.identifier
        )
        
        homeCollectionView.register(
            MissionsSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: MissionsSectionCollectionViewCell.identifier
        )
        
        homeCollectionView.register(
            AstronautsSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: AstronautsSectionCollectionViewCell.identifier
        )
        
        homeCollectionView.register(
            UpcomingEventsSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: UpcomingEventsSectionCollectionViewCell.identifier
        )
        
    }
    
    func loadData() {
        
        Task {
            await homeViewModel.fetchData()
        }
        
    }
    
}

private extension HomeView {
    
    func createCompositionalLayout() -> UICollectionViewCompositionalLayout {
        
        let layout = UICollectionViewCompositionalLayout { [weak self] sectionIndex, _ in
            return self?.getSection(for: sectionIndex)
        }
        
        return layout
    }
    
    func getSection(for index: Int) -> NSCollectionLayoutSection? {
        
        guard let sectionType = HomeSectionType(rawValue: index) else { return nil }
        
        let section = layoutProvider.layoutForSection(sectionType)
                
        if sectionType == .latestNews {
            
            section.visibleItemsInvalidationHandler = { [weak self] visibleItems, contentOffset, environment in
                
                guard let self = self else { return }
                
                let pageWidth = environment.container.contentSize.width
                guard pageWidth > 0 else { return }
                
                let currentPage = Int(round(contentOffset.x / pageWidth))
                
                Task {
                    
                    await MainActor.run {
                        self.newsFooterView?.updateCurrentPage(to: currentPage)
                    }
                    
                }
            }
            
        }
        
        return section
        
    }
    
}

private extension HomeView {
    
    func setUpDataSource() {
        
        dataSource = UICollectionViewDiffableDataSource(
            collectionView: homeCollectionView,
            cellProvider: { [weak self] collectionView, indexPath, item in
                
                switch item {
                case .latestNews(let newsResult):
                    return self?.configureCell(
                        NewsSectionCollectionViewCell.self,
                        with: newsResult,
                        for: indexPath
                    )
                case .upcomingLaunches(let upcomingLaunchResult):
                    return self?.configureCell(
                        UpcomingLaunchSectionCollectionViewCell.self,
                        with: upcomingLaunchResult,
                        for: indexPath
                    )
                case .missions(let missionResult):
                    return self?.configureCell(
                        MissionsSectionCollectionViewCell.self,
                        with: missionResult,
                        for: indexPath
                    )
                case .astronauts(let astronautResult):
                    return self?.configureCell(
                        AstronautsSectionCollectionViewCell.self,
                        with: astronautResult,
                        for: indexPath
                    )
                case .upcomingEvents(let upcomingEventResult):
                    return self?.configureCell(
                        UpcomingEventsSectionCollectionViewCell.self,
                        with: upcomingEventResult,
                        for: indexPath
                    )
                }
            })
        
        dataSource?.supplementaryViewProvider = {
            [weak self] collectionView, kind, indexPath in
            
            switch kind {
                
            case UICollectionView.elementKindSectionHeader:
                
                guard let header = collectionView.dequeueReusableSupplementaryView(
                    ofKind: kind,
                    withReuseIdentifier: SectionHeaderReusableView.identifier,
                    for: indexPath
                ) as? SectionHeaderReusableView else {
                    return nil
                }
                
                let section = self?.dataSource?.snapshot().sectionIdentifiers[indexPath.section]
                
                header.configure(with: section)
                header.delegate = self
                
                return header
                
            case UICollectionView.elementKindSectionFooter:
                
                guard let footerView = collectionView.dequeueReusableSupplementaryView(
                    ofKind: kind,
                    withReuseIdentifier: SectionFooterReusableView.identifier,
                    for: indexPath
                ) as? SectionFooterReusableView else {
                    return nil
                }
                
                let numberOfItems = self?.dataSource?.snapshot().numberOfItems(inSection: .latestNews) ?? 0
                
                self?.newsFooterView = footerView
                            
                footerView.configure(numberOfPages: numberOfItems)
                                
                return footerView
                
            default:
                return nil
            }
                        
        }
        
    }
    
    func updateDataSource() {
        
        var snapshot = NSDiffableDataSourceSnapshot<HomeSectionType, HomeItemType>()
        
        let sections = HomeSectionType.allCases
        
        snapshot.appendSections(sections)
        
        snapshot.appendItems(homeViewModel.newsItems(), toSection: .latestNews)
        
        if let upcomingLaunch = homeViewModel.upcomingLaunchItem() {
            snapshot.appendItems([upcomingLaunch], toSection: .upcomingLaunches)
        }
        
        snapshot.appendItems(homeViewModel.missionsItem(), toSection: .missions)
        
        snapshot.appendItems(homeViewModel.astronautsItem(), toSection: .astronauts)
        
        snapshot.appendItems(homeViewModel.upcomingEventsItem(), toSection: .upcomingEvents)
        
        dataSource?.apply(snapshot, animatingDifferences: true)
        
    }
    
    func configureCell<T: CollectionViewSectionSharedProtocol>(
        _ cellType: T.Type,
        with item: Decodable,
        for indexPath: IndexPath
    ) -> T {
        
        guard let cell = homeCollectionView.dequeueReusableCell(
            withReuseIdentifier: cellType.identifier,
            for: indexPath
        ) as? T else {
            fatalError("Unable to dequeu \(cellType)")
        }
        
        cell.configure(with: item)
        
        return cell
        
    }
    
}
