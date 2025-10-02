//
//  ViewController.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 29.09.2025.
//

import UIKit

final class EDevletViewController: UIViewController {
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(resource: .eDevletLogo)
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let logoImageContainerView: UIView = {
        let view = UIView()
        view.frame = CGRect(x: 0, y: 0, width: 120, height: 40)
        return view
    }()
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.backgroundColor = .clear
        return collectionView
    }()
    
    private var dataSource: UICollectionViewDiffableDataSource<Section, Item>?
    
    private let sections: [Section] = Bundle.main.decodeLocalJSONFile([Section].self, from: "EDevlet")

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setupViews()
        setUpConstraints()
        setUpCellRegistration()
        setLayoutToCollectionView()
        setUpDataSource()
        
    }

}

private extension EDevletViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemGroupedBackground
        
        navigationController?.navigationBar.tintColor = .systemBackground
        navigationController?.navigationBar.scrollEdgeAppearance = .init()
        
        navigationItem.titleView = logoImageContainerView
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "info.circle.fill"),
            style: .plain,
            target: self,
            action: nil
        )
        
        navigationItem.leftBarButtonItem?.tintColor = .systemGray

    }
    
    func setupViews() {
        
        logoImageContainerView.addSubview(logoImageView)
        logoImageView.frame = logoImageContainerView.bounds
        
        view.addSubview(collectionView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
        ])
        
    }
    
    func setUpCellRegistration() {
        
        collectionView.register(
            SectionHeaderSharedReusableView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SectionHeaderSharedReusableView.identifier
        )
        
        collectionView.register(
            SectionFooterSharedReusableView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter,
            withReuseIdentifier: SectionFooterSharedReusableView.identifier
        )
        
        collectionView.register(
            WelcomeSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: WelcomeSectionCollectionViewCell.identifier
        )
        
        collectionView.register(
            AtamSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: AtamSectionCollectionViewCell.identifier
        )
        
        collectionView.register(
            FeaturedSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: FeaturedSectionCollectionViewCell.identifier
        )
        
        collectionView.register(
            ConceptSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: ConceptSectionCollectionViewCell.identifier
        )
        
        collectionView.register(
            ListSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: ListSectionCollectionViewCell.identifier
        )
        
        collectionView.register(
            BarcodeSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: BarcodeSectionCollectionViewCell.identifier
        )
        
        collectionView.register(
            DiscoverSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: DiscoverSectionCollectionViewCell.identifier
        )
        
        collectionView.register(
            HelperSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: HelperSectionCollectionViewCell.identifier
        )
        
    }
    
    func setLayoutToCollectionView() {
        
        collectionView.setCollectionViewLayout(createCompositionalLayout(), animated: true)
        
    }

}

//MARK: Compositional Layout
private extension EDevletViewController {
    
    func createCompositionalLayout() -> UICollectionViewCompositionalLayout {
        
        let layout = UICollectionViewCompositionalLayout { [weak self] sectionIndex, _ in
            return self?.getSection(for: sectionIndex)
        }
        
        return layout
        
    }
    
    func getSection(for index: Int) -> NSCollectionLayoutSection {
        
        let section = sections[index]
        
        switch section.type {
        case .welcome:
            return createSection(
                itemWidth: .fractionalWidth(1),
                itemHeight: .fractionalHeight(1),
                interItemSpacing: 16,
                groupItemsCount: 1,
                innerGroupDirection: .horizontal,
                innerGroupWidth: .fractionalWidth(0.4),
                innerGroupHeight: .estimated(120),
                interGroupSpacing: 16,
                sectionInsets: NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16),
                headerHeightDimension: 45,
                footerHeightDimension: 25,
                scrollingBehavior: .continuous
            )
        case .atam:
            return createSection(
                itemWidth: .fractionalWidth(1),
                itemHeight: .fractionalHeight(1),
                groupItemsCount: 1,
                innerGroupDirection: .vertical,
                innerGroupWidth: .fractionalWidth(1),
                innerGroupHeight: .estimated(120),
                sectionInsets: NSDirectionalEdgeInsets(top: 25, leading: 16, bottom: 0, trailing: 16),
                footerHeightDimension: 25
            )
        case .featured:
            return createSection(
                itemWidth: .fractionalWidth(0.9),
                itemHeight: .fractionalHeight(0.5),
                interItemSpacing: 8,
                groupItemsCount: 2,
                innerGroupDirection: .vertical,
                innerGroupWidth: .fractionalWidth(0.88),
                innerGroupHeight: .estimated(130),
                interGroupSpacing: 16,
                sectionInsets: NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16),
                headerHeightDimension: 45,
                footerHeightDimension: 25,
                scrollingBehavior: .groupPaging
            )
        case .concept:
            return createSection(
                itemWidth: .fractionalWidth(0.9),
                itemHeight: .fractionalHeight(0.5),
                interItemSpacing: 8,
                groupItemsCount: 2,
                innerGroupDirection: .vertical,
                innerGroupWidth: .fractionalWidth(0.88),
                innerGroupHeight: .estimated(130),
                interGroupSpacing: 16,
                sectionInsets: NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16),
                headerHeightDimension: 45,
                footerHeightDimension: 25,
                scrollingBehavior: .groupPaging
            )
        case .list:
            return createSection(
                itemWidth: .fractionalWidth(1),
                itemHeight: .fractionalHeight(1),
                interItemSpacing: 16,
                groupItemsCount: 1,
                innerGroupDirection: .horizontal,
                innerGroupWidth: .fractionalWidth(0.4),
                innerGroupHeight: .estimated(120),
                interGroupSpacing: 16,
                sectionInsets: NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16),
                headerHeightDimension: 45,
                footerHeightDimension: 25,
                scrollingBehavior: .continuous
            )
        case .barcode:
            return createSection(
                itemWidth: .fractionalWidth(1),
                itemHeight: .fractionalHeight(1),
                groupItemsCount: 2,
                innerGroupDirection: .horizontal,
                innerGroupWidth: .fractionalWidth(0.9),
                innerGroupHeight: .estimated(120),
                interGroupSpacing: 16,
                sectionInsets: NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16),
                headerHeightDimension: 45,
                footerHeightDimension: 25,
                scrollingBehavior: .groupPaging
            )
        case .discover:
            return createSection(
                itemWidth: .fractionalWidth(1),
                itemHeight: .fractionalHeight(1),
                groupItemsCount: 2,
                innerGroupDirection: .horizontal,
                innerGroupWidth: .fractionalWidth(0.9),
                innerGroupHeight: .estimated(120),
                interGroupSpacing: 16,
                sectionInsets: NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16),
                headerHeightDimension: 45,
                footerHeightDimension: 25,
                scrollingBehavior: .groupPaging
            )
        case .helper:
            return createSection(
                itemWidth: .fractionalWidth(1),
                itemHeight: .fractionalHeight(1),
                groupItemsCount: 1,
                innerGroupDirection: .vertical,
                innerGroupWidth: .fractionalWidth(1),
                innerGroupHeight: .estimated(120),
                sectionInsets: NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16),
                headerHeightDimension: 45,
                footerHeightDimension: 25
            )
        }
        
    }
    
    func createSection(
        itemWidth: NSCollectionLayoutDimension,
        itemHeight: NSCollectionLayoutDimension,
        interItemSpacing: CGFloat = .zero,
        groupItemsCount: Int = 1,
        innerGroupDirection: SectionGroupDirectionType,
        innerGroupWidth: NSCollectionLayoutDimension,
        innerGroupHeight: NSCollectionLayoutDimension,
        interGroupSpacing: CGFloat = .zero,
        sectionInsets: NSDirectionalEdgeInsets = .zero,
        headerHeightDimension: CGFloat? = nil,
        footerHeightDimension: CGFloat? = nil,
        scrollingBehavior: UICollectionLayoutSectionOrthogonalScrollingBehavior = .none
    ) -> NSCollectionLayoutSection {
        
        let itemSize = NSCollectionLayoutSize(
            widthDimension: itemWidth,
            heightDimension: itemHeight
        )
        
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let innerGroupSize = NSCollectionLayoutSize(
            widthDimension: innerGroupWidth,
            heightDimension: innerGroupHeight
        )
        
        let innerGroup: NSCollectionLayoutGroup
        
        if groupItemsCount > 1 {
            
            let subitems = Array(repeating: item, count: groupItemsCount)
            
            switch innerGroupDirection {
            case .horizontal:
                innerGroup = .horizontal(layoutSize: innerGroupSize, subitems: subitems)
            case .vertical:
                innerGroup = .vertical(layoutSize: innerGroupSize, subitems: subitems)
            }
            
        } else {
            
            switch innerGroupDirection {
            case .horizontal:
                innerGroup = .horizontal(layoutSize: innerGroupSize, subitems: [item])
            case .vertical:
                innerGroup = .vertical(layoutSize: innerGroupSize, subitems: [item])
            }
            
        }
        
        innerGroup.interItemSpacing = .fixed(interItemSpacing)
        
        let section = NSCollectionLayoutSection(group: innerGroup)
        
        section.interGroupSpacing = interGroupSpacing
        section.contentInsets = sectionInsets
        section.orthogonalScrollingBehavior = scrollingBehavior
        
        section.boundarySupplementaryItems = []
        
        if let header = createSectionHeader(heightDimension: headerHeightDimension) {
            section.boundarySupplementaryItems.append(header)
        }
        
        if let footer = createSectionFooter(heightDimension: footerHeightDimension) {
            section.boundarySupplementaryItems.append(footer)
        }
                
        return section
        
    }
    
    func createSectionHeader(heightDimension: CGFloat? = nil) -> NSCollectionLayoutBoundarySupplementaryItem? {
        
        if let heightDimension {
            
            let headerSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .absolute(heightDimension)
            )
            
            let header = NSCollectionLayoutBoundarySupplementaryItem(
                layoutSize: headerSize,
                elementKind: UICollectionView.elementKindSectionHeader,
                alignment: .top
            )
            
            return header
            
        }
        
        return nil
        
    }
    
    func createSectionFooter(heightDimension: CGFloat? = nil) -> NSCollectionLayoutBoundarySupplementaryItem? {
        
        if let heightDimension {
            
            let footerSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .absolute(heightDimension)
            )
            
            let footer = NSCollectionLayoutBoundarySupplementaryItem(
                layoutSize: footerSize,
                elementKind: UICollectionView.elementKindSectionFooter,
                alignment: .bottom
            )
            
            return footer
            
        }
        
        return nil
        
    }
    
    
}

//MARK: Data Source
private extension EDevletViewController {
    
    func setUpDataSource() {
        
        createDataSource()
        updateDataSource()
        
    }
    
    func createDataSource() {
        
        dataSource = UICollectionViewDiffableDataSource(
            collectionView: collectionView,
            cellProvider: {
                [weak self] collectionView,
                indexPath,
                itemIdentifier in
                
                guard let section = self?.sections[indexPath.section] else {
                    fatalError("Section not found!")
                }
                
                switch section.type {
                    
                case .welcome:
                    return self?.configureCell(
                        WelcomeSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                    
                case .atam:
                    return self?.configureCell(
                        AtamSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                    
                case .featured:
                    return self?.configureCell(
                        FeaturedSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                    
                case .concept:
                    return self?.configureCell(
                        ConceptSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                    
                case .list:
                    return self?.configureCell(
                        ListSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                case .barcode:
                    return self?.configureCell(
                        BarcodeSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                    
                case .discover:
                    return self?.configureCell(
                        DiscoverSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                case .helper:
                    return self?.configureCell(
                        HelperSectionCollectionViewCell.self,
                        with: itemIdentifier,
                        for: indexPath
                    )
                    
                }
                
            })
        
        dataSource?.supplementaryViewProvider = {
            collectionView,
            kind,
            indexPath in
            
            switch kind {
                
            case UICollectionView.elementKindSectionHeader:
                
                guard let header = collectionView.dequeueReusableSupplementaryView(
                    ofKind: kind,
                    withReuseIdentifier: SectionHeaderSharedReusableView.identifier,
                    for: indexPath
                ) as? SectionHeaderSharedReusableView else {
                    return nil
                }
                
                let section = self.sections[indexPath.section]
                
                header.configure(with: section)
                
                return header
                
            case UICollectionView.elementKindSectionFooter:
                
                guard let footer = collectionView.dequeueReusableSupplementaryView(
                    ofKind: kind,
                    withReuseIdentifier: SectionFooterSharedReusableView.identifier,
                    for: indexPath
                ) as? SectionFooterSharedReusableView else {
                    return nil
                }
                
                return footer
                
            default:
                return UICollectionViewCell()
                
            }

        }
        
    }
    
    func configureCell<T: SectionCollectionViewCellProtocol>(
        _ cellType: T.Type,
        with item: Item,
        for indexPath: IndexPath
    ) -> T {
        
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: cellType.identifier,
            for: indexPath
        ) as? T else {
            fatalError(
                "Unable to dequeu \(cellType)"
            )
        }
        
        cell.configure(with: item)
        
        return cell
        
    }
    
    func updateDataSource() {
        
        var snapshot = NSDiffableDataSourceSnapshot<Section, Item>()
        
        snapshot.appendSections(sections)
        
        for section in sections {
            snapshot.appendItems(section.items, toSection: section)
        }
        
        dataSource?.apply(snapshot, animatingDifferences: true)
        
    }
    
}

