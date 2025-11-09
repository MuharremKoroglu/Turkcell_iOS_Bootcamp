//
//  HomeView.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

protocol HomeViewDelegate: AnyObject {
    func didTapSearchPlaceholderButton()
    func didTapAudioButton(for word: WordModel)
    func didTapTodaysWordSection(word: String)
}

final class HomeView: UIView {
    
    weak var delegate: HomeViewDelegate?
    
    private let headerBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .softHoney
        view.layer.cornerRadius = 32
        return view
    }()
    
    private let appTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Word Hive"
        label.font = UIFont.systemFont(ofSize: 36, weight: .heavy)
        label.textColor = .darkGray
        label.textAlignment = .center
        return label
    }()
    
    private lazy var searchPlaceholderButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        configuration.baseBackgroundColor = .white
        configuration.baseForegroundColor = .systemGray
        configuration.cornerStyle = .capsule
        configuration.image = UIImage(systemName: "magnifyingglass")
        configuration.imagePadding = 8
        configuration.imagePlacement = .leading
        
        var container = AttributeContainer()
        container.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        configuration.attributedTitle = AttributedString("Explore the Hive", attributes: container)
        
        let button = UIButton(configuration: configuration)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.accessibilityIdentifier = "HomeSearchPlaceholderButton"
        
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.1
        
        button.addTarget(self, action: #selector(searchPlaceholderButtonTapped), for: .touchUpInside)
        
        return button
    }()
    
    private lazy var headerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [appTitleLabel, searchPlaceholderButton])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 12
        return stackView
    }()
    
    private lazy var homeCollectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: createCompositionalLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        collectionView.showsVerticalScrollIndicator = false
        collectionView.backgroundColor = .clear
        return collectionView
    }()
    
    private var collectionViewDataSource: UICollectionViewDiffableDataSource<HomeSectionTypes, HomeItemTypes>?
    
    private var todaysWord: WordModel?
    private var trendingWords: [ScoredWordModel] = []
    private var confusedWords: [ConfusedWordsModel] = []
    
    private let layoutManager: CompositionalLayoutManagerProtocol
    
    init(
        frame: CGRect,
        layoutManager: CompositionalLayoutManagerProtocol = DependencyContainerManager.layoutManager
    ) {
        self.layoutManager = layoutManager
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        setUpCellRegistration()
        setUpDataSource()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension HomeView {
    
    func configure(
        todaysWord: WordModel,
        trendingWords: [ScoredWordModel],
        confusedWords: [ConfusedWordsModel]
    ) {
        
        self.todaysWord = todaysWord
        self.trendingWords = trendingWords
        self.confusedWords = confusedWords
        
        updateDataSource()
        
    }
    
}

extension HomeView: TodaysWordSectionCollectionViewCellDelegate {
    
    func didTappedAudioButton() {
        guard let todaysWord = self.todaysWord else { return }
        delegate?.didTapAudioButton(for: todaysWord)
    }
    
}

extension HomeView: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let item = collectionViewDataSource?.itemIdentifier(for: indexPath) else { return }
        
        switch item {
        case .todaysWord(let todaysWord):
            
            guard let word = todaysWord.word else { return }
                        
            delegate?.didTapTodaysWordSection(word: word)
            
        default:
            break
        }
        
    }
    
}

private extension HomeView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .clear
        isHidden = true
        
        headerBackgroundView.addSubViews(
            headerStackView
        )
        
        addSubViews(
            headerBackgroundView,
            homeCollectionView
        )
                
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            headerBackgroundView.topAnchor.constraint(equalTo: topAnchor),
            headerBackgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            headerBackgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            headerBackgroundView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.3),
            
            headerStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 12),
            headerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            headerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            
            searchPlaceholderButton.widthAnchor.constraint(equalTo: headerBackgroundView.widthAnchor, multiplier: 0.85),
            searchPlaceholderButton.heightAnchor.constraint(equalToConstant: 50),
            
            homeCollectionView.topAnchor.constraint(equalTo: headerBackgroundView.bottomAnchor, constant: 8),
            homeCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            homeCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            homeCollectionView.bottomAnchor.constraint(equalTo: bottomAnchor),

        ])
        
    }
    
    func setUpCellRegistration() {
        
        homeCollectionView.register(
            SectionHeaderSharedReusableView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SectionHeaderSharedReusableView.identifier
        )
        
        homeCollectionView.register(
            TodaysWordSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: TodaysWordSectionCollectionViewCell.identifier
        )
        
        homeCollectionView.register(
            TrendingWordsSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: TrendingWordsSectionCollectionViewCell.identifier
        )
        
        homeCollectionView.register(
            ConfusedWordsSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: ConfusedWordsSectionCollectionViewCell.identifier
        )
        
    }
    
    @objc private func searchPlaceholderButtonTapped() {
        delegate?.didTapSearchPlaceholderButton()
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
        
        guard let sectionType = HomeSectionTypes(rawValue: index) else { return nil }
        
        switch sectionType {
        case .todaysWord:
            return createTodaysWordSection()
        case .trendingWords:
            return createTrendingWordsSection()
        case .confusedWords:
            return createConfusedWordsSection()
        }
                
    }
    
    func createTodaysWordSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .estimated(50),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .fractionalWidth(1),
            height: .estimated(50),
            interItemSpacing: 0,
            subitems: [item]
        )
        
        let header = layoutManager.createSupplementaryItem(
            elementKind: UICollectionView.elementKindSectionHeader,
            width: .fractionalWidth(1.0),
            height: .absolute(40),
            alignment: .top
        )
        
        let section = layoutManager.createSection(
            group: group,
            interGroupSpacing: 0,
            sectionInsets: .init(top: 0, leading: 16, bottom: 8, trailing: 16),
            scrollingBehavior: .none,
            header: header,
            footer: nil
        )
        
        return section
        
    }
    
    func createTrendingWordsSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .estimated(150),
            height: .fractionalHeight(1),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .estimated(150),
            height: .absolute(60),
            interItemSpacing: 0,
            subitems: [item]
        )
        
        let header = layoutManager.createSupplementaryItem(
            elementKind: UICollectionView.elementKindSectionHeader,
            width: .fractionalWidth(1.0),
            height: .absolute(40),
            alignment: .top
        )
        
        let section = layoutManager.createSection(
            group: group,
            interGroupSpacing: 16,
            sectionInsets: .init(top: 0, leading: 16, bottom: 8, trailing: 16),
            scrollingBehavior: .continuous,
            header: header,
            footer: nil
        )
        
        return section
        
    }
    
    func createConfusedWordsSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .absolute(270),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .fractionalWidth(0.8),
            height: .absolute(270),
            interItemSpacing: 0,
            subitems: [item]
        )
        
        let header = layoutManager.createSupplementaryItem(
            elementKind: UICollectionView.elementKindSectionHeader,
            width: .fractionalWidth(1.0),
            height: .absolute(40),
            alignment: .top
        )
        
        let section = layoutManager.createSection(
            group: group,
            interGroupSpacing: 16,
            sectionInsets: .init(top: 0, leading: 16, bottom: 8, trailing: 16),
            scrollingBehavior: .groupPaging,
            header: header,
            footer: nil
        )
        
        return section

    }
    
}

private extension HomeView {
    
    func setUpDataSource() {
        
        collectionViewDataSource = UICollectionViewDiffableDataSource(
            collectionView: homeCollectionView,
            cellProvider: { [weak self] collectionView, indexPath, item in
                
                guard let self = self else { return nil }
                
                switch item {
                case .todaysWord(let word):
                    
                    let cell = self.configureCell(
                        TodaysWordSectionCollectionViewCell.self,
                        with: word,
                        for: indexPath
                    )
                    cell.delegate = self
                    return cell
                    
                case .trendingWords(let words):
                    
                    let cell = self.configureCell(
                        TrendingWordsSectionCollectionViewCell.self,
                        with: words,
                        for: indexPath
                    )
                    return cell
                    
                case .confusedWords(let words):
                    
                    let cell = self.configureCell(
                        ConfusedWordsSectionCollectionViewCell.self,
                        with: words,
                        for: indexPath
                    )
                    return cell
                    
                }
            })
        
        collectionViewDataSource?.supplementaryViewProvider = {
            [weak self] collectionView, kind, indexPath in
            
            if kind == UICollectionView.elementKindSectionHeader {
                
                guard let header = collectionView.dequeueReusableSupplementaryView(
                    ofKind: kind,
                    withReuseIdentifier: SectionHeaderSharedReusableView.identifier,
                    for: indexPath
                ) as? SectionHeaderSharedReusableView else {
                    return nil
                }
                
                let section = self?.collectionViewDataSource?.snapshot().sectionIdentifiers[indexPath.section]
                
                header.configure(with: section?.title)
                
                return header

            }
            
            return nil
                        
        }
        
    }
    
    func updateDataSource() {
        
        var snapshot = NSDiffableDataSourceSnapshot<HomeSectionTypes, HomeItemTypes>()
        
        let sections = HomeSectionTypes.allCases
        
        snapshot.appendSections(sections)
        
        snapshot.appendItems(todaysWordItem(), toSection: .todaysWord)
        snapshot.appendItems(trendingWordsItem(), toSection: .trendingWords)
        snapshot.appendItems(confusedWordsItem(), toSection: .confusedWords)
        
        collectionViewDataSource?.apply(snapshot, animatingDifferences: true)
        
    }
    
    func todaysWordItem() -> [HomeItemTypes] {
        guard let todaysWord else { return [] }
        return [HomeItemTypes.todaysWord(todaysWord)]
    }
    
    func trendingWordsItem() -> [HomeItemTypes] {
        return trendingWords.map({ HomeItemTypes.trendingWords($0)})
    }
    
    func confusedWordsItem() -> [HomeItemTypes] {
        return confusedWords.map({ HomeItemTypes.confusedWords($0)})
    }
    
    func configureCell<T: CollectionViewSectionSharedProtocol>(
        _ cellType: T.Type,
        with item: Any,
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
