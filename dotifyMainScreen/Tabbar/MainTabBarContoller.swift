//
//  MainTabBarContoller.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 28.11.2026.
//

import Foundation
import UIKit
import SnapKit

final class MainTabBarContoller: UITabBarController {
    
    private let miniPlayer = MiniPlayerView()
    private let mainTabBar = MainTabBarView()
    private var tracks: [Track] = []

    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        setupMainTabBar()
//        setupColorTab()
        setupMiniPlayer()
        
        miniPlayer.configure(title: "Цветы", artist: "ssshhhiiittt!", image: UIImage(named: "track4"))
        
    }
    
    private func makeNavigationController(root: UIViewController, image: String, selectedImage: String) -> UINavigationController {
        let root = root
        
        let navigation = UINavigationController(rootViewController: root)
        
        navigation.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: image), selectedImage: UIImage(systemName: selectedImage))
        
        navigation.navigationBar.prefersLargeTitles = true
        
        return navigation

    }
    
    private func setupTabs(){
        let home = makeNavigationController(root: ViewController(), image: "house", selectedImage: "house.fill")
        let folder = makeNavigationController(root: SecondViewController(), image: "folder", selectedImage: "folder.fill")
        let search = makeNavigationController(root: SecondViewController(), image: "magnifyingglass", selectedImage: "magnifyingglass.fill")
        let settings = makeNavigationController(root: SecondViewController(), image: "gear", selectedImage: "gear.fill")
        
        viewControllers = [home, folder, search, settings]
        
        selectedIndex = 0
    }
    
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view.bringSubviewToFront(mainTabBar)
        view.bringSubviewToFront(miniPlayer)
    }
    
//    private func setupColorTab(){
//        tabBar.tintColor = .white
//        tabBar.unselectedItemTintColor = .systemGray
//    }
    
    private func setupMainTabBar() {

        // Скрываем системный TabBar
        if #available(iOS 18.0, *) {
            setTabBarHidden(true, animated: false)
        } else {
            tabBar.isHidden = true
        }

        view.addSubview(mainTabBar)

        mainTabBar.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(8)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(8)
            make.height.equalTo(64)
        }

        mainTabBar.onTabSelected = { [weak self] index in
            self?.selectedIndex = index
        }
    }
    
    private func setupMiniPlayer() {
        view.addSubview(miniPlayer)

        miniPlayer.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(8)
            make.bottom.equalTo(mainTabBar.snp.top).offset(-4)
            make.height.equalTo(64)
        }

        viewControllers?.forEach {
            $0.additionalSafeAreaInsets.bottom = 144
        }
    }
    
    func configureTrack(with track: Track) {
        miniPlayer.configure(title: track.name, artist: track.artist, image: UIImage(named: track.image))
    }
    
    
}
