//
//  ViewController.swift
//  Animations
//
//  Created by Erick :) Vazquez on 26/11/25.
//

import UIKit

struct Animation {
    let name: String
    let backgroundColor: UIColor
}

class ViewController: UIViewController {

    var loaderView: LoaderView!
    var segmentedControl: UISegmentedControl!
    let animations = [
        Animation(name: "404", backgroundColor: .systemRed),
        Animation(name: "bird", backgroundColor: .systemCyan),
        Animation(name: "running-cat", backgroundColor: .systemOrange)
    ]
    let segmentControlNames = ["Error 404", "Pajarito", "Gatito"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        playAnimation(for: animations.first!)
        segmentedControl.addTarget(self, action: #selector(changeAnimation), for: .valueChanged)
    }
    
    private func setupUI() {
        loaderView = LoaderView()
        loaderView.frame.size = CGSize(width: 400, height: 400)
        loaderView.center = view.center
        

        segmentedControl = UISegmentedControl(items: segmentControlNames)

        segmentedControl.selectedSegmentIndex = 0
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
    
    func playAnimation(for animation: Animation) {
        loaderView.playAnimation(named: animation.name)
        view.backgroundColor = animation.backgroundColor
    }
    
    // MARK: Acciones
    @objc func changeAnimation(_ sender: UISegmentedControl) {
        playAnimation(for: animations[sender.selectedSegmentIndex])
    }
}
