//
//  UIElements.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 28.11.2026.
//

import Foundation
import UIKit
import SnapKit

//MARK: - InfoView

final class InfoView: UIView {
    
    private let mainImage: UIImageView = {
        var main = UIImageView()
        main.image = UIImage(systemName: "play.circle.fill")
        main.clipsToBounds = true
        main.contentMode = .scaleAspectFill
        return main
    }()

    private let dotifuLogo: UIImageView = {
        
        let view = UIImageView()
        view.clipsToBounds = true
        view.image = UIImage(systemName: "play.circle.fill")
        view.contentMode = .scaleAspectFill
        return view
        
    }()
    
    private let mainLabel: UILabel = {
        let label = UILabel()
        label.text = "Вечер в оттенках вашего вкуса"
        label.font = .systemFont(ofSize: 34, weight: .heavy)
        label.textColor = .white
        label.numberOfLines = 0
        return label
        
    }()
    
    private let buttonPlay: UIButton = {
        var play = UIButton.Configuration.plain()
        play.image = UIImage(systemName: "play.circle.fill")
        play.imagePlacement = .trailing
        play.contentInsets = .zero
        play.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(pointSize: 70, weight: .bold)
        play.baseForegroundColor = .white
        let bth = UIButton(configuration: play)
        return bth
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
        addSubview(mainImage)
        addSubview(dotifuLogo)
        addSubview(mainLabel)
        addSubview(buttonPlay)
        setupView()
    
}
    
    private func setupView(){
        
        
        mainImage.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        dotifuLogo.snp.makeConstraints {
            $0.top.leading.equalToSuperview().inset(16)
            $0.width.equalTo(80)
            $0.height.equalTo(80)
        }

        mainLabel.snp.makeConstraints {
            $0.leading.bottom.equalToSuperview().inset(16)
            $0.trailing.equalTo(buttonPlay.snp.leading).offset(-12)
        }

        buttonPlay.snp.makeConstraints {
            $0.bottom.trailing.equalToSuperview().inset(16)
            $0.size.equalTo(100)
        }
    }
    }

//MARK: - AlbumView
final class AlbumView: UIView {

    private let coverImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.clipsToBounds = true
        image.layer.cornerRadius = 18
        image.backgroundColor = .darkGray
        return image
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .heavy)
        label.textColor = .white
        label.numberOfLines = 1
        return label
    }()

    private let artistLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.textColor = .lightGray
        label.numberOfLines = 1
        return label
    }()


    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }


    private func setupUI() {
        addSubview(coverImage)
        addSubview(titleLabel)
        addSubview(artistLabel)

        setupConstraints()
    }

    private func setupConstraints() {

        coverImage.snp.makeConstraints {
            $0.top.leading.trailing.equalToSuperview()
            $0.height.equalTo(coverImage.snp.width).multipliedBy(0.5)
        }

        titleLabel.snp.makeConstraints {
            $0.top.equalTo(coverImage.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview()
        }

        artistLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalToSuperview()
            $0.bottom.lessThanOrEqualToSuperview()
        }
    }


    func configure(
        image: UIImage?,
        title: String,
        artist: String
    ) {
        coverImage.image = image
        titleLabel.text = title
        artistLabel.text = artist
    }
}

//MARK: - InfoView

final class TrackView: UIView {

    private let coverImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.clipsToBounds = true
        image.layer.cornerRadius = 6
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

    private let moreButton: UIButton = {
        var config = UIButton.Configuration.plain()

        config.image = UIImage(systemName: "ellipsis")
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

    private lazy var textStack: UIStackView = {
        let stack = UIStackView(
            arrangedSubviews: [titleLabel, artistLabel]
        )

        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 4

        return stack
    }()


    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        addSubview(coverImage)
        addSubview(textStack)
        addSubview(moreButton)
        
        setupConstraints()
    }

    private func setupConstraints() {

        coverImage.snp.makeConstraints {
            $0.leading.equalToSuperview()
            $0.centerY.equalToSuperview()
            $0.size.equalTo(56)
            $0.top.greaterThanOrEqualToSuperview()
            $0.bottom.lessThanOrEqualToSuperview()
        }

        moreButton.snp.makeConstraints {
            $0.trailing.equalToSuperview().offset(-24)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(44)
        }

        textStack.snp.makeConstraints {
            $0.leading.equalTo(coverImage.snp.trailing).offset(12)
            $0.trailing.equalTo(moreButton.snp.leading).offset(8)
            $0.centerY.equalToSuperview()
        }
    }


    func configure(
        image: UIImage?,
        title: String,
        artist: String
    ) {
        coverImage.image = image
        titleLabel.text = title
        artistLabel.text = artist
    }

}
