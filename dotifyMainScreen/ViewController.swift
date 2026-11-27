//
//  ViewController.swift
//  dotifyMainScreen
//
//  Created by kubmakk on 27.11.2026.
//

import UIKit

class ViewController: UIViewController {
    
    private let dotifuLogo: UIImageView = {
        
        let view = UIImageView()
        return view
        
    }()
    
    private let mainFieldText: UITextField = {
        let text = UITextField()
        return text
        
    }()
    
    private let myAlbumsTexField: UITextField = {
        let text = UITextField()
        return text
    }

    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = false
        return scrollView
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

