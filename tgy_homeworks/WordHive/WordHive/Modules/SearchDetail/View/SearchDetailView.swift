//
//  SearchDetailView.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 8.11.2025.
//

import UIKit

protocol SearchDetailDelegate: AnyObject {
    func didTappedAudioButton(for word: WordModel)
}

final class SearchDetailView: UIView {
    
    weak var delegate: SearchDetailDelegate?
    
    private let headerBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .softHoney
        view.layer.cornerRadius = 32
        return view
    }()
    
    private let wordLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 40, weight: .heavy)
        label.textColor = .darkGray
        label.accessibilityIdentifier = "SearchDetailWordLabel"
        return label
    }()
    
    private let phoneticLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        label.textColor = .gray
        return label
    }()
    
    private lazy var audioSharedButton: AudioSharedButton = {
        let button = AudioSharedButton(
            buttonColor: .darkGray,
            pointSize: 24,
            target: self,
            action: #selector(didTappedAudioButton)
        )
        return button
    }()
    
    private lazy var headerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [wordLabel, phoneticLabel, audioSharedButton])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 8
        return stackView
    }()
    
    private lazy var detailCollectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: createCompositionalLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        collectionView.showsVerticalScrollIndicator = false
        collectionView.backgroundColor = .clear
        return collectionView
    }()
    
    private var collectionViewDataSource: UICollectionViewDiffableDataSource<SearchDetailSectionTypes, SearchDetailItemTypes>?
    
    private var selectedFilter: SpeechTypes? = nil
    
    private var searchedWord: WordModel?
    private var synonyms: [ScoredWordModel] = []
    private var antonyms: [ScoredWordModel] = []
    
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

extension SearchDetailView {
    
    func configure(
        searchedWord: WordModel,
        synonyms: [ScoredWordModel],
        antonyms: [ScoredWordModel]
    ) {
        self.searchedWord = searchedWord
        self.synonyms = synonyms
        self.antonyms = antonyms
        self.selectedFilter = nil
        
        populateHeader(with: searchedWord)
        updateDataSource()
    }
}

extension SearchDetailView: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let item = collectionViewDataSource?.itemIdentifier(for: indexPath) else {
            return
        }
        
        switch item {
        case .filter(let filterItem):
            selectedFilter = filterItem.speechType
            updateDataSource()
        default:
            break

        }

    }
    
}

private extension SearchDetailView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .clear
        isHidden = true
        
        headerBackgroundView.addSubViews(
            headerStackView
        )
        
        addSubViews(
            headerBackgroundView,
            detailCollectionView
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
            
            detailCollectionView.topAnchor.constraint(equalTo: headerBackgroundView.bottomAnchor, constant: 8),
            detailCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            detailCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            detailCollectionView.bottomAnchor.constraint(equalTo: bottomAnchor)
            
        ])
        
    }
    
    func populateHeader(with wordModel: WordModel) {
        
        wordLabel.text = wordModel.word?.capitalized
        
        phoneticLabel.text = wordModel.phonetics.first(
            where: { $0.text != nil }
        )?.text ?? ""
        
        let validAudio = wordModel.phonetics.first(
            where: {$0.audio != nil && !$0.audio!.isEmpty}
        )
        
        if validAudio != nil {
            audioSharedButton.enabled()
        } else {
            audioSharedButton.disabled()
        }
        
    }
    
    func setUpCellRegistration() {
        
        detailCollectionView.register(
            SectionHeaderSharedReusableView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SectionHeaderSharedReusableView.identifier
        )
        
        detailCollectionView.register(
            FilterButtonCollectionViewCell.self,
            forCellWithReuseIdentifier: FilterButtonCollectionViewCell.identifier
        )
        
        detailCollectionView.register(
            MeaningSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: MeaningSectionCollectionViewCell.identifier
        )
        
        detailCollectionView.register(
            RelatedWordSectionCollectionViewCell.self,
            forCellWithReuseIdentifier: RelatedWordSectionCollectionViewCell.identifier
        )
        
    }
    
    @objc func didTappedAudioButton() {
        guard let word = searchedWord else { return }
        delegate?.didTappedAudioButton(for: word)
    }
    
}

private extension SearchDetailView {
    
    func createCompositionalLayout() -> UICollectionViewCompositionalLayout {
        let layout = UICollectionViewCompositionalLayout { [weak self] sectionIndex, _ in
            guard let sectionType = self?.collectionViewDataSource?.snapshot().sectionIdentifiers[sectionIndex] else {
                return nil
            }
            return self?.getSection(for: sectionType)
        }
        return layout
    }
    
    func getSection(for sectionType: SearchDetailSectionTypes) -> NSCollectionLayoutSection? {
        
        switch sectionType {
        case .filters:
            return createFiltersSection()
        case .meanings:
            return createMeaningsSection()
        case .synonyms:
            return createRelatedWordsSection()
        case .antonyms:
            return createRelatedWordsSection()
        }
        
    }
    
    func createFiltersSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .estimated(100),
            height: .fractionalHeight(1),
            insets: .init(top: 4, leading: 0, bottom: 4, trailing: 0)
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .estimated(100),
            height: .absolute(60),
            interItemSpacing: 0,
            subitems: [item]
        )
        
        let section = layoutManager.createSection(
            group: group,
            interGroupSpacing: 16,
            sectionInsets: .init(top: 0, leading: 16, bottom: 0, trailing: 16),
            scrollingBehavior: .continuous,
            header: nil,
            footer: nil
        )
        
        return section
        
    }
    
    func createMeaningsSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .estimated(100),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .vertical,
            width: .fractionalWidth(1),
            height: .estimated(100),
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
            sectionInsets: .init(top: 0, leading: 16, bottom: 16, trailing: 16),
            scrollingBehavior: .none,
            header: header,
            footer: nil
        )
        return section
        
    }
    
    func createRelatedWordsSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .estimated(150),
            height: .fractionalHeight(1),
            insets: .init(top: 4, leading: 0, bottom: 4, trailing: 0)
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
            sectionInsets: .init(top: 0, leading: 16, bottom: 16, trailing: 16),
            scrollingBehavior: .continuous,
            header: header,
            footer: nil
        )
        
        return section
        
    }
}

private extension SearchDetailView {
    
    func setUpDataSource() {
        
        collectionViewDataSource = UICollectionViewDiffableDataSource(
            collectionView: detailCollectionView,
            cellProvider: { [weak self] collectionView, indexPath, item in
                
                guard let self else { return nil }
                
                switch item {
                case .filter(let filterItem):
                    
                    let cell = self.configureCell(
                        FilterButtonCollectionViewCell.self,
                        with: filterItem,
                        for: indexPath
                    )
                    
                    return cell
                    
                case .meaning(let meaningItem):
                    
                    let cell = self.configureCell(
                        MeaningSectionCollectionViewCell.self,
                        with: meaningItem.meaning,
                        for: indexPath
                    )
                    return cell
                    
                case .relatedWord(let scoredWord):
                    
                    let cell = self.configureCell(
                        RelatedWordSectionCollectionViewCell.self,
                        with: scoredWord,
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
                
                if section == .filters {
                    return nil
                }
                
                header.configure(with: section?.title)
                
                return header
            }
            
            return nil
            
        }
        
    }
    
    func updateDataSource() {
        
        var snapshot = NSDiffableDataSourceSnapshot<SearchDetailSectionTypes, SearchDetailItemTypes>()
        
        if let meanings = searchedWord?.meanings, !meanings.isEmpty {
            snapshot.appendSections([.filters])
            
            var filterItems: [FilterItem] = [
                FilterItem(speechType: nil, isSelected: selectedFilter == nil)
            ]
            
            var seenTypes: Set<SpeechTypes> = []
            let uniqueSpeechTypes = meanings.compactMap { $0.partOfSpeech }
                .filter { speechType in
                    
                    if seenTypes.contains(speechType) {
                        return false
                    } else {
                        seenTypes.insert(speechType)
                        return true
                    }
                    
                }
            
            filterItems.append(contentsOf: uniqueSpeechTypes.map { speechType in
                FilterItem(speechType: speechType, isSelected: selectedFilter == speechType)
            })
            
            snapshot.appendItems(filterItems.map { .filter($0) }, toSection: .filters)
        }
        
        if let meanings = searchedWord?.meanings, !meanings.isEmpty {
            let filteredMeanings: [MeaningModel]
            if let selectedFilter = selectedFilter {
                filteredMeanings = meanings.filter { $0.partOfSpeech == selectedFilter }
            } else {
                filteredMeanings = meanings
            }
            
            if !filteredMeanings.isEmpty {
                snapshot.appendSections([.meanings])
                let items = filteredMeanings.map { MeaningItem(meaning: $0) }
                snapshot.appendItems(items.map { .meaning($0) }, toSection: .meanings)
            }
        }
        
        if !synonyms.isEmpty {
            snapshot.appendSections([.synonyms])
            snapshot.appendItems(synonyms.map { .relatedWord($0) }, toSection: .synonyms)
        }
        
        if !antonyms.isEmpty {
            snapshot.appendSections([.antonyms])
            snapshot.appendItems(antonyms.map { .relatedWord($0) }, toSection: .antonyms)
        }
        
        collectionViewDataSource?.apply(snapshot, animatingDifferences: true)
        
    }
    
    func configureCell<T: CollectionViewSectionSharedProtocol>(
        _ cellType: T.Type,
        with item: Any,
        for indexPath: IndexPath
    ) -> T {
        guard let cell = detailCollectionView.dequeueReusableCell(
            withReuseIdentifier: cellType.identifier,
            for: indexPath
        ) as? T else {
            fatalError("Unable to dequeue \(cellType)")
        }
        cell.configure(with: item)
        return cell
    }
    
}
