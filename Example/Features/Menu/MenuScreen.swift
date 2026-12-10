//
//  MenuScreen.swift
//  Example
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit
import ReminderFramework

protocol MenuScreenDelegate: AnyObject {
    func tappedOnboardingButton()
    func tappedCheckboxButton()
    func tappedCustomButton()
}

class MenuScreen: UIView {
    private weak var delegate: MenuScreenDelegate?
    
    func delegate(delegate: MenuScreenDelegate) {
        self.delegate = delegate
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Example Menu"
        label.font = Typography.heading
        label.textAlignment = .center
        return label
    }()
    
    private lazy var onboardingButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Onboarding", for: .normal)
        button.layer.cornerRadius = Metric.medium
        button.backgroundColor = Color.primaryRedBase
        button.tintColor = Color.gray800
        button.addTarget(self, action: #selector(tappedOnboardingButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var checkboxButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Checkbox", for: .normal)
        button.layer.cornerRadius = Metric.medium
        button.backgroundColor = Color.primaryRedBase
        button.tintColor = Color.gray800
        button.addTarget(self, action: #selector(tappedCheckboxButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var customButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("CustomButton", for: .normal)
        button.layer.cornerRadius = Metric.medium
        button.backgroundColor = Color.primaryRedBase
        button.tintColor = Color.gray800
        button.addTarget(self, action: #selector(tappedCustomButton), for: .touchUpInside)
        return button
    }()
    
    @objc
    private func tappedOnboardingButton(_ sender: UIButton) {
        delegate?.tappedOnboardingButton()
    }
    
    @objc
    private func tappedCheckboxButton(_ sender: UIButton) {
        delegate?.tappedCheckboxButton()
    }
    
    @objc
    private func tappedCustomButton(_ sender: UIButton) {
        delegate?.tappedCustomButton()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addVisualElements()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addVisualElements() {
        backgroundColor = Color.gray600
        
        addSubview(titleLabel)
        addSubview(onboardingButton)
        addSubview(checkboxButton)
        addSubview(customButton)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            onboardingButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Metric.medium),
            onboardingButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metric.medium),
            onboardingButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metric.medium),
            onboardingButton.heightAnchor.constraint(equalToConstant: Metric.huge),
            
            checkboxButton.topAnchor.constraint(equalTo: onboardingButton.bottomAnchor, constant: Metric.medium),
            checkboxButton.leadingAnchor.constraint(equalTo: onboardingButton.leadingAnchor),
            checkboxButton.trailingAnchor.constraint(equalTo: onboardingButton.trailingAnchor),
            checkboxButton.heightAnchor.constraint(equalTo: onboardingButton.heightAnchor),
            
            customButton.topAnchor.constraint(equalTo: checkboxButton.bottomAnchor, constant: Metric.medium),
            customButton.leadingAnchor.constraint(equalTo: onboardingButton.leadingAnchor),
            customButton.trailingAnchor.constraint(equalTo: onboardingButton.trailingAnchor),
            customButton.heightAnchor.constraint(equalTo: onboardingButton.heightAnchor)
        ])
    }
}
