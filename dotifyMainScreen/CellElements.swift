//
//  CellElements.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 28.11.2026.
//

import Foundation
import UIKit
import SnapKit

final class InfoCell: UICollectionViewCell {

    static let identifier = "InfoCell"

    private let infoView = InfoView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        contentView.addSubview(infoView)

        infoView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

final class AlbumCell: UICollectionViewCell {

    static let identifier = "AlbumCell"

    private let albumView = AlbumView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        contentView.addSubview(albumView)

        albumView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    func configure(with album: Album) {
        albumView.configure(
            image: UIImage(named: album.image),
            title: album.title,
            artist: album.artist
        )
    }
}

final class TrackCell: UICollectionViewCell {

    static let identifier = "TrackCell"

    private let trackView = TrackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        contentView.addSubview(trackView)

        trackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    func configure(with track: Track) {
        trackView.configure(image: UIImage(named: track.image), title: track.name, artist: track.artist)
    }
}
