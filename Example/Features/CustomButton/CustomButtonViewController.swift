//
//  CustomButtonViewController.swift
//  Example
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit
import ReminderFramework

class CustomButtonViewController: UIViewController {

    private lazy var customTitleButton: CustomButton = {
        let customButton = CustomButton(title: "Entrar")
        customButton.translatesAutoresizingMaskIntoConstraints = false
        customButton.delegate(delegate: self)
        return customButton
    }()
    
    private lazy var customIconLeadingButton: CustomButton = {
        guard let startImage = UIImage(named: "star") else { return customTitleButton }
        let customButton = CustomButton(title: "Entrar",
                                            icon: startImage,
                                            iconPosition: .leading)
        customButton.delegate(delegate: self)
        customButton.translatesAutoresizingMaskIntoConstraints = false
        return customButton
    }()
    
    private lazy var customIconTrailingButton: CustomButton = {
        guard let startImage = UIImage(named: "star") else { return customTitleButton }
        let customButton = CustomButton(title: "Entrar",
                                            icon: startImage,
                                            iconPosition: .trailing)
        customButton.delegate(delegate: self)
        customButton.translatesAutoresizingMaskIntoConstraints = false
        return customButton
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
        
        view.addSubview(customTitleButton)
        view.addSubview(customIconLeadingButton)
        view.addSubview(customIconTrailingButton)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            customTitleButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: Metric.regular),
            customTitleButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Metric.medium),
            customTitleButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Metric.medium),
            customTitleButton.heightAnchor.constraint(equalToConstant: Metric.huge),
            
            customIconLeadingButton.topAnchor.constraint(equalTo: customTitleButton.bottomAnchor, constant: Metric.medium),
            customIconLeadingButton.leadingAnchor.constraint(equalTo: customTitleButton.leadingAnchor),
            customIconLeadingButton.trailingAnchor.constraint(equalTo: customTitleButton.trailingAnchor),
            customIconLeadingButton.heightAnchor.constraint(equalTo: customTitleButton.heightAnchor),
            
            customIconTrailingButton.topAnchor.constraint(equalTo: customIconLeadingButton.bottomAnchor, constant: Metric.medium),
            customIconTrailingButton.leadingAnchor.constraint(equalTo: customTitleButton.leadingAnchor),
            customIconTrailingButton.trailingAnchor.constraint(equalTo: customTitleButton.trailingAnchor),
            customIconTrailingButton.heightAnchor.constraint(equalTo: customTitleButton.heightAnchor),
        ])
    }
}

extension CustomButtonViewController: CustomButtonDelegate {
    func buttonAction() {
        print("Tocou no botão")
    }
}
