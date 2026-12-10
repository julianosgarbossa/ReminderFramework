//
//  MenuViewController.swift
//  Example
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

import UIKit
import ReminderFramework

class MenuViewController: UIViewController {
    
    private var screen: MenuScreen?
    
    override func loadView() {
        screen = MenuScreen()
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configProtocols()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationController?.navigationBar.isHidden = true
    }
    
    private func configProtocols() {
        screen?.delegate(delegate: self)
    }
}

extension MenuViewController: MenuScreenDelegate {
    func tappedOnboardingButton() {
        let onboarding = OnboardingView()
        let steps = [
            (UIImage(named: "image1"), "Bem Vindo ao Onnboarding do Reminder"),
            (UIImage(named: "image2"), "Para cadastrar seus remédios é super simples"),
            (UIImage(named: "image3"), "Selecione o horário da primeira dose, e as subsequentes"),
            (UIImage(named: "image4"), "Iremos te lembrar de tomar no horário correto."),
        ]
        onboarding.presentOnboarding(view: view, steps: steps)
    }
    
    func tappedCheckboxButton() {
        let checkbox = CheckboxViewController()
        navigationController?.pushViewController(checkbox, animated: true)
    }
    
    func tappedCustomButton() {
        let customButton = CustomButtonViewController()
        navigationController?.pushViewController(customButton, animated: true)
    }
}
