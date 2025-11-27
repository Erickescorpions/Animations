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
        let fish = LoaderView()
        fish.frame.size = CGSize(width: 400, height: 400)
        fish.center = self.view.center
        view.addSubview(fish)
        view.backgroundColor = .cyan
    }

}
