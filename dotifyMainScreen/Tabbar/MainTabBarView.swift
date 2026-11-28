//
//  MainTabBarView.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 28.11.2026.
//

import UIKit
import SnapKit

final class MainTabBarView: UIView {

    var onTabSelected: ((Int) -> Void)?

    private var buttons: [UIButton] = []

    private let icons = ["house", "folder", "magnifyingglass", "gear"]

    private let selectedIcons = ["house.fill", "folder.fill", "magnifyingglass", "gear.fill"]

    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.alignment = .fill
        stack.spacing = 4
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        selectTab(index: 0)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        backgroundColor = UIColor(white: 26.0 / 255.0, alpha: 1)

        layer.cornerRadius = 30
        clipsToBounds = true

        addSubview(stackView)

        stackView.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(8)
            make.centerY.equalToSuperview()
            make.height.equalTo(60)
        }

        for index in icons.indices {
            let button = UIButton(type: .custom)

            button.tag = index
            button.tintColor = .gray

            button.addTarget(
                self,
                action: #selector(tabTapped(_:)),
                for: .touchUpInside
            )

            buttons.append(button)
            stackView.addArrangedSubview(button)
        }
    }

    func selectTab(index: Int) {
        let config = UIImage.SymbolConfiguration(
            pointSize: 24,
            weight: .medium
        )

        for (i, button) in buttons.enumerated() {
            let isSelected = i == index
            button.isSelected = isSelected
            button.setImage(UIImage( systemName: isSelected ? selectedIcons[i] : icons[i], withConfiguration: config), for: .normal)
            button.tintColor = isSelected ? .white : .gray
            button.backgroundColor = .clear
        }
    }

    @objc private func tabTapped(_ sender: UIButton) {
        selectTab(index: sender.tag)
        onTabSelected?(sender.tag)
    }
}
