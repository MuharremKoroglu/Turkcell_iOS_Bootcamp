//
//  CompositionalLayoutManagerProtocol.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

protocol CompositionalLayoutManagerProtocol {
    
    func createItem(
        width: NSCollectionLayoutDimension,
        height: NSCollectionLayoutDimension,
        insets: NSDirectionalEdgeInsets
    ) -> NSCollectionLayoutItem
    
    func createGroup(
        direction: SectionGroupDirectionType,
        width: NSCollectionLayoutDimension,
        height: NSCollectionLayoutDimension,
        interItemSpacing: CGFloat,
        subitems: [NSCollectionLayoutItem]
    ) -> NSCollectionLayoutGroup
    
    func createSupplementaryItem(
        elementKind: String,
        width: NSCollectionLayoutDimension,
        height: NSCollectionLayoutDimension,
        alignment: NSRectAlignment
    ) -> NSCollectionLayoutBoundarySupplementaryItem
    
    func createSection(
        group: NSCollectionLayoutGroup,
        interGroupSpacing: CGFloat,
        sectionInsets: NSDirectionalEdgeInsets,
        scrollingBehavior: UICollectionLayoutSectionOrthogonalScrollingBehavior,
        header: NSCollectionLayoutBoundarySupplementaryItem?,
        footer: NSCollectionLayoutBoundarySupplementaryItem?
    ) -> NSCollectionLayoutSection

}

final class CompositionalLayoutManager: CompositionalLayoutManagerProtocol {
    
    func createItem(
        width: NSCollectionLayoutDimension,
        height: NSCollectionLayoutDimension,
        insets: NSDirectionalEdgeInsets
    ) -> NSCollectionLayoutItem {
        
        let itemSize = NSCollectionLayoutSize(
            widthDimension: width,
            heightDimension: height
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        item.contentInsets = insets
        
        return item
    }
    
    func createGroup(
        direction: SectionGroupDirectionType,
        width: NSCollectionLayoutDimension,
        height: NSCollectionLayoutDimension,
        interItemSpacing: CGFloat,
        subitems: [NSCollectionLayoutItem]
    ) -> NSCollectionLayoutGroup {
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: width,
            heightDimension: height
        )
        
        let group: NSCollectionLayoutGroup
        switch direction {
        case .horizontal:
            group = .horizontal(layoutSize: groupSize, subitems: subitems)
        case .vertical:
            group = .vertical(layoutSize: groupSize, subitems: subitems)
        }
        
        group.interItemSpacing = .fixed(interItemSpacing)
        
        return group
    }
    
    func createSupplementaryItem(
        elementKind: String,
        width: NSCollectionLayoutDimension,
        height: NSCollectionLayoutDimension,
        alignment: NSRectAlignment
    ) -> NSCollectionLayoutBoundarySupplementaryItem {
        
        let itemSize = NSCollectionLayoutSize(
            widthDimension: width,
            heightDimension: height
        )
        
        let supplementaryItem = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: itemSize,
            elementKind: elementKind,
            alignment: alignment
        )
        
        return supplementaryItem
    }
    
    func createSection(
        group: NSCollectionLayoutGroup,
        interGroupSpacing: CGFloat,
        sectionInsets: NSDirectionalEdgeInsets = .zero,
        scrollingBehavior: UICollectionLayoutSectionOrthogonalScrollingBehavior = .none,
        header: NSCollectionLayoutBoundarySupplementaryItem?,
        footer: NSCollectionLayoutBoundarySupplementaryItem?
    ) -> NSCollectionLayoutSection {
        
        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = interGroupSpacing
        section.contentInsets = sectionInsets
        section.orthogonalScrollingBehavior = scrollingBehavior
        
        var boundarySupplementaryItems: [NSCollectionLayoutBoundarySupplementaryItem] = []
        
        if let header {
            boundarySupplementaryItems.append(header)
        }
        
        if let footer {
            boundarySupplementaryItems.append(footer)
        }
        
        section.boundarySupplementaryItems = boundarySupplementaryItems
        
        return section
    }
    
}
