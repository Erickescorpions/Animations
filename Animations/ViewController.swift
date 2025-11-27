//
//  ViewController.swift
//  Animations
//
//  Created by Erick :) Vazquez on 26/11/25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        let loaderView = LoaderView()
        loaderView.frame.size = CGSize(width: 400, height: 400)
        loaderView.center = self.view.center
        view.addSubview(loaderView)
        view.backgroundColor = .cyan
        
        loaderView.playAnimation(named: "bird")
    }

}
