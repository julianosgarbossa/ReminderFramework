//
//  CheckboxViewController.swift
//  Example
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit
import ReminderFramework

class CheckboxViewController: UIViewController {
    
    private lazy var checkbox: ToogleCheckBoxButton = {
        let checkbox = ToogleCheckBoxButton()
        checkbox.translatesAutoresizingMaskIntoConstraints = false
        return checkbox
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        addVisualElements()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationController?.navigationBar.isHidden = false
    }
    
    private func addVisualElements() {
        view.backgroundColor = Color.gray600
        
        view.addSubview(checkbox)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            checkbox.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            checkbox.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            checkbox.widthAnchor.constraint(equalToConstant: Metric.giant),
            checkbox.heightAnchor.constraint(equalToConstant: Metric.giant)
        ])
    }
}
