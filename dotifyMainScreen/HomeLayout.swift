//
//  HomeLayout.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 27.11.2026.
//

import Foundation
import UIKit

enum HomeSection: Int, CaseIterable {
    case mainScreen
    case myAlbums
    case recommendation
}

enum HomeLayout {
    static func create() -> UICollectionViewCompositionalLayout{
        
        UICollectionViewCompositionalLayout { index, _ in
        
        guard let section = HomeSection(rawValue: index) else {
                return nil
        }
            
        switch section {
            
        case .mainScreen: return makeInfoSection()
        case .myAlbums: return makeAlbumSection()
        case .recommendation: return makeRecommendationSection()
        }
        }
    }
    
}

extension HomeLayout {

    private static func makeInfoSection()
        -> NSCollectionLayoutSection {

        let item = NSCollectionLayoutItem(
            layoutSize: NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .fractionalHeight(1)
            )
        )

        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .absolute(440)
            ),
            subitems: [item]
        )

        let section = NSCollectionLayoutSection(group: group)

        section.orthogonalScrollingBehavior = .none

        section.contentInsets = NSDirectionalEdgeInsets(
            top: 16, leading: 16,
            bottom: 16, trailing: 16
        )

        return section
    }
    
    private static func makeAlbumSection() -> NSCollectionLayoutSection {

        let item = NSCollectionLayoutItem(
            layoutSize: NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .fractionalHeight(1)
            )
        )

        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(0.3),
                heightDimension: .absolute(240)
            ),
            subitems: [item]
        )

        let section = NSCollectionLayoutSection(group: group)

        section.orthogonalScrollingBehavior = .continuous

        section.interGroupSpacing = 12
        
        section.boundarySupplementaryItems = [makeSectionHeader()]

        section.contentInsets = NSDirectionalEdgeInsets(
            top: 16,
            leading: 16,
            bottom: 16,
            trailing: 16
        )

        return section
    }
    
    private static func makeRecommendationSection()
        -> NSCollectionLayoutSection {

        let item = NSCollectionLayoutItem(
            layoutSize: NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .absolute(66)
            )
        )

        let group = NSCollectionLayoutGroup.vertical(
            layoutSize: NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1),
                heightDimension: .absolute(140)
            ),
            subitems: [item, item]
        )

        group.interItemSpacing = .fixed(8)

        let section = NSCollectionLayoutSection(group: group)

        section.orthogonalScrollingBehavior = .groupPaging
        section.interGroupSpacing = 12

        section.contentInsets = NSDirectionalEdgeInsets(
            top: 16,
            leading: 16,
            bottom: 16,
            trailing: 16
        )

        section.boundarySupplementaryItems = [makeSectionHeader()]

        return section
    }
    
    
    private static func makeSectionHeader()
        -> NSCollectionLayoutBoundarySupplementaryItem {

        let headerSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1),
            heightDimension: .absolute(44)
        )

        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )

        return header
    }
}
