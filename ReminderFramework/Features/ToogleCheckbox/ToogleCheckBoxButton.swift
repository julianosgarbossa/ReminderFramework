//
//  ToogleCheckBoxButton.swift
//  ReminderFramework
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

public class ToogleCheckBoxButton: UIButton {
    private var isCheked: Bool = false
    private let chekedImage = UIImage(named: "checkboxTrue")
    private let unchekedImage = UIImage(named: "checkboxFalse")
    
    @objc
    private func toogleCheckBox() {
        isCheked.toggle()
        setImage(isCheked ? chekedImage : unchekedImage, for: .normal)
    }
    
    public init() {
        super.init(frame: .zero)
        setImage(unchekedImage, for: .normal)
        addTarget(self, action: #selector(toogleCheckBox), for: .touchUpInside)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func getIsCheckedState() -> Bool {
        return isCheked
    }
}
