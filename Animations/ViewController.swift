//
//  ViewController.swift
//  Animations
//
//  Created by Erick :) Vazquez on 26/11/25.
//

import UIKit

class ViewController: UIViewController {

    var loaderView: LoaderView!
    var segmentedControl: UISegmentedControl!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        loaderView = LoaderView()
        loaderView.frame.size = CGSize(width: 400, height: 400)
        loaderView.center = view.center
        view.backgroundColor = .cyan

        loaderView.playAnimation(named: "bird")

        segmentedControl = UISegmentedControl(items: [
            "Anim1", "Anim2", "Anim3",
        ])

        segmentedControl.selectedSegmentIndex = UISegmentedControl.noSegment
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(loaderView)
        view.addSubview(segmentedControl)
        
        NSLayoutConstraint.activate([
            segmentedControl.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            segmentedControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            segmentedControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            segmentedControl.heightAnchor.constraint(equalToConstant: 30)
        ])
    }

}
