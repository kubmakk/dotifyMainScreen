//
//  ViewController.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 27.11.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    private var albums: [Album] = []
    private var tracks: [Track] = []
    
    private lazy var collectionView: UICollectionView = {

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: HomeLayout.create()
        )

        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        
        collectionView.dataSource = self
        collectionView.delegate = self

        collectionView.register(
            InfoCell.self,
            forCellWithReuseIdentifier: InfoCell.identifier
        )

        collectionView.register(
            AlbumCell.self,
            forCellWithReuseIdentifier: AlbumCell.identifier
        )

        collectionView.register(
            TrackCell.self,
            forCellWithReuseIdentifier: TrackCell.identifier
        )

        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemPink
        
        view.addSubview(collectionView)
        
        collectionView.snp.makeConstraints { make in
            make.edges.equalTo(view)
            make.leading.trailing.equalTo(16)
        }
        loadMockData()
    }
    
    private func loadMockData() {
        let track1 = Track(name: "Blinding Lights", duration: 200, artist: "Harry Styles")
        let track2 = Track(name: "Levitating", duration: 203, artist: "Post Malone")
        let track3 = Track(name: "Save Your Tears", duration: 215, artist: "Dua Lipa")
        let track4 = Track(name: "Watermelon Sugar", duration: 174, artist: "The Weeknd")
        let track5 = Track(name: "Don't Start Now", duration: 183, artist: "ssshhhiiittt!")
        let track6 = Track(name: "Circles", duration: 211, artist: "Nirvana")

        self.tracks = [track1, track2, track3, track4, track5, track6]

        let album1 = Album(title: "Для вас", artist: "The Weeknd, Dua Lipa")
        let album2 = Album(title: "Открытия", artist: "Dua Lipa, ssshhhiiittt!")
        let album3 = Album(title: "Fine Line", artist: "Harry Styles")
        let album4 = Album(title: "Hollywood's Bleeding", artist: "Post Malone")
        let album5 = Album(title: "1989 (Taylor's Version)", artist: "Taylor Swift")

        self.albums = [album1, album2, album3, album4, album5]

        collectionView.reloadData()
    }

}

extension ViewController: UICollectionViewDelegate {

}

extension ViewController: UICollectionViewDataSource {

    func numberOfSections(
        in collectionView: UICollectionView
    ) -> Int {
        return HomeSection.allCases.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {

        guard let section = HomeSection(rawValue: section) else {
            return 0
        }

        switch section {
        case .mainScreen:
            return 1

        case .myAlbums:
            return albums.count

        case .recommendation:
            return tracks.count
        }
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        guard let section = HomeSection(
            rawValue: indexPath.section
        ) else {
            fatalError("Unknown section")
        }

        switch section {

        case .mainScreen:
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: InfoCell.identifier,
                for: indexPath
            ) as! InfoCell

            return cell

        case .myAlbums:
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: AlbumCell.identifier,
                for: indexPath
            ) as! AlbumCell

            cell.configure(with: albums[indexPath.item])

            return cell

        case .recommendation:
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: TrackCell.identifier,
                for: indexPath
            ) as! TrackCell

            cell.configure(with: tracks[indexPath.item])

            return cell
        }
    }
}

