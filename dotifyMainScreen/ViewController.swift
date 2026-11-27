//
//  ViewController.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 27.11.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    private let infoView = InfoView()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(infoView)
        infoView.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview()
            $0.top.equalTo(view).offset(30)
            $0.height.equalTo(440)
        }
        view.backgroundColor = .systemPink
    }
    


}

    
