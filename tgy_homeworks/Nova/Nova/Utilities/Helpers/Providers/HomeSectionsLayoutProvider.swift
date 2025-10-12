//
//  HomeLayoutFactory.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import UIKit

protocol HomeLayoutProviderProtocol {
    func layoutForSection(_ section: HomeSectionType) -> NSCollectionLayoutSection
}

final class HomeLayoutProvider: HomeLayoutProviderProtocol {

    private let layoutManager: CompositionalLayoutManagerProtocol
    
    init(layoutManager: CompositionalLayoutManagerProtocol) {
        self.layoutManager = layoutManager
    }
    
    func layoutForSection(_ section: HomeSectionType) -> NSCollectionLayoutSection {
        switch section {
        case .latestNews:
            return createNewsSection()
        case .upcomingLaunches:
            return createUpcomingLaunchSection()
        case .missions:
            return createMissionsSection()
        case .astronauts:
            return createAstronautsSection()
        case .upcomingEvents:
            return createUpcomingEventsSection()
        }
    }
    
    private func createNewsSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .fractionalHeight(1),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .fractionalWidth(1),
            height: .absolute(216),
            interItemSpacing: 0,
            subitems: [item]
        )
        
        let footer = layoutManager.createSupplementaryItem(
            elementKind: UICollectionView.elementKindSectionFooter,
            width: .fractionalWidth(1),
            height: .absolute(30),
            alignment: .bottom
        )
        
        let section = layoutManager.createSection(
            group: group,
            interGroupSpacing: 8,
            sectionInsets: .zero,
            scrollingBehavior: .groupPagingCentered,
            header: nil,
            footer: footer
        )
        
        return section
    }
    
    private func createUpcomingLaunchSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .absolute(264),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .fractionalWidth(1),
            height: .absolute(264),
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
            sectionInsets: .init(top: 0, leading: 0, bottom: 8, trailing: 0),
            scrollingBehavior: .none,
            header: header,
            footer: nil
        )
        
        return section
        
    }
    
    private func createMissionsSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .absolute(130),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .fractionalWidth(0.5),
            height: .absolute(130),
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
            sectionInsets: .init(top: 0, leading: 0, bottom: 8, trailing: 0),
            scrollingBehavior: .continuous,
            header: header,
            footer: nil
        )
        
        return section
                
    }
    
    private func createAstronautsSection() -> NSCollectionLayoutSection {
        
        let firstItem = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .absolute(70),
            insets: .zero
        )
        
        let secondItem = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .absolute(70),
            insets: .zero
        )
        
        let innerGroup = layoutManager.createGroup(
            direction: .vertical,
            width: .fractionalWidth(1),
            height: .absolute(150),
            interItemSpacing: 0,
            subitems: [firstItem, secondItem]
        )
        
        let outerGroup = layoutManager.createGroup(
            direction: .horizontal,
            width: .fractionalWidth(0.9),
            height: .absolute(150),
            interItemSpacing: 0,
            subitems: [innerGroup]
        )
        
        let header = layoutManager.createSupplementaryItem(
            elementKind: UICollectionView.elementKindSectionHeader,
            width: .fractionalWidth(1.0),
            height: .absolute(40),
            alignment: .top
        )
        
        let section = layoutManager.createSection(
            group: outerGroup,
            interGroupSpacing: 16,
            sectionInsets: .zero,
            scrollingBehavior: .groupPaging,
            header: header,
            footer: nil
        )
        
        return section
                
    }
    
    private func createUpcomingEventsSection() -> NSCollectionLayoutSection {
        
        let item = layoutManager.createItem(
            width: .fractionalWidth(1),
            height: .absolute(130),
            insets: .zero
        )
        
        let group = layoutManager.createGroup(
            direction: .horizontal,
            width: .fractionalWidth(0.92),
            height: .absolute(130),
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
            sectionInsets: .init(top: 0, leading: 0, bottom: 8, trailing: 0),
            scrollingBehavior: .groupPaging,
            header: header,
            footer: nil
        )
        
        return section
                
    }
    
}
