//
//  UIElements.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 28.11.2026.
//

import Foundation
import UIKit
import SnapKit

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

final class AlbumView: UIView {}

final class TrackView: UIView {}
