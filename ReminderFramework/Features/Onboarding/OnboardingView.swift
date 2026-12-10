//
//  OnboardingView.swift
//  ReminderFramework
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

public class OnboardingView: UIView {
    private var steps: [(image: UIImage?, text: String)] = []
    private var currentStep = 0
    
    private lazy var backgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Color.gray100.withAlphaComponent(0.6)
        return view
    }()
    
    private lazy var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var messageLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = Color.gray700
        label.font = Typography.heading
        label.numberOfLines = 0
        label.textAlignment = .center
        label.alpha = 0
        return label
    }()
    
    private lazy var nextButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Próximo", for: .normal)
        button.titleLabel?.font = Typography.subHeading
        button.setTitleColor(Color.primaryRedBase, for: .normal)
        button.addTarget(self, action: #selector(tappedNextButton), for: .touchUpInside)
        return button
    }()
    
    @objc
    private func tappedNextButton(_ sender: UIButton) {
        currentStep += 1
        if currentStep < steps.count {
            updateStep()
        } else {
            dismiss()
        }
    }
    
    public init() {
        super.init(frame: .zero)
        addVisualElements()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addVisualElements() {
        addSubview(backgroundView)
        addSubview(imageView)
        addSubview(messageLabel)
        addSubview(nextButton)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            backgroundView.topAnchor.constraint(equalTo: topAnchor),
            backgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            imageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -Metric.giant),
            imageView.widthAnchor.constraint(equalToConstant: 200),
            imageView.heightAnchor.constraint(equalToConstant: 200),
            
            messageLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: Metric.medium),
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Metric.medium),
            messageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Metric.medium),
            
            nextButton.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: Metric.medium),
            nextButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            
        ])
    }
    
    private func updateStep(animated: Bool = false) {
        let step = steps[currentStep]
        imageView.image = step.image
        messageLabel.text = step.text
        
        if animated {
            animatedTextEntry()
        } else {
            messageLabel.alpha = 1
            messageLabel.transform = .identity
        }
    }
    
    private func animatedTextEntry() {
        messageLabel.alpha = 0
        messageLabel.transform = CGAffineTransform(translationX: -bounds.width, y: 0)
        
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseOut) { [weak self] in
            self?.messageLabel.alpha = 1
            self?.messageLabel.transform = .identity
        }
    }
    
    private func dismiss() {
        removeFromSuperview()
    }
    
    public func presentOnboarding(view: UIView, steps: [(image: UIImage?, text: String)]) {
        self.steps = steps
        self.currentStep = 0
        
        view.addSubview(self)
        translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: view.topAnchor),
            leadingAnchor.constraint(equalTo: view.leadingAnchor),
            trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        
        view.layoutIfNeeded()
        updateStep(animated: true)
    }
}
