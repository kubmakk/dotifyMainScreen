//
//  MiniPlayerView.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 28.11.2026.
//

import Foundation
import UIKit
import SnapKit

final class MiniPlayerView: UIView {
    
    private let coverImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.clipsToBounds = true
        image.layer.cornerRadius = 23
        image.backgroundColor = .darkGray
        return image
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .white
        label.numberOfLines = 1
        return label
    }()

    private let artistLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .lightGray
        label.numberOfLines = 1
        return label
    }()

    private let plusButton: UIButton = {
        var config = UIButton.Configuration.plain()

        config.image = UIImage(systemName: "plus")
        config.baseForegroundColor = .lightGray
        config.contentInsets = .zero

        config.preferredSymbolConfigurationForImage =
            UIImage.SymbolConfiguration(
                pointSize: 22,
                weight: .semibold
            )

        let button = UIButton(configuration: config)
        button.accessibilityLabel = "Дополнительные действия"

        return button
    }()
    
    private let buttonPlay: UIButton = {
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: "pause.fill")
        config.contentInsets = .zero
        config.baseForegroundColor = .white
        config.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(pointSize: 18, weight: .bold)
        let button = UIButton(configuration: config)
        return button
    }()
    

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func setupUI(){
        clipsToBounds = true
        backgroundColor = UIColor(white: 26/255 , alpha: 1)
        layer.cornerRadius = 30
        clipsToBounds = true
        addSubview(coverImage)
        addSubview(titleLabel)
        addSubview(artistLabel)
        addSubview(plusButton)
        addSubview(buttonPlay)
        
        
        setupView()
    
    }
    
    private func setupView() {

        coverImage.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(8)
            make.centerY.equalToSuperview()
            make.size.equalTo(46)
        }

        buttonPlay.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(8)
            make.centerY.equalToSuperview()
            make.size.equalTo(44)
        }

        plusButton.snp.makeConstraints { make in
            make.trailing.equalTo(buttonPlay.snp.leading).offset(-8)
            make.centerY.equalToSuperview()
            make.size.equalTo(32)
        }

        titleLabel.snp.makeConstraints { make in
            make.leading.equalTo(coverImage.snp.trailing).offset(10)
            make.trailing.equalTo(plusButton.snp.leading).offset(-8)
            make.bottom.equalTo(snp.centerY).offset(-1)
        }

        artistLabel.snp.makeConstraints { make in
            make.leading.trailing.equalTo(titleLabel)
            make.top.equalTo(snp.centerY).offset(1)
        }
        
    }
    
    func configure(
        title: String,
        artist: String,
        image: UIImage?
    ) {
        titleLabel.text = title
        artistLabel.text = artist
        coverImage.image = image
    }
    
}
