//
//  CustomButton.swift
//  ReminderFramework
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

public protocol CustomButtonDelegate: AnyObject {
    func buttonAction()
}

public class CustomButton: UIButton {
    public enum IconPosition {
        case leading
        case trailing
    }

    private weak var delegate: CustomButtonDelegate?
    
    public func delegate(delegate: CustomButtonDelegate) {
        self.delegate = delegate
    }
    
    private var customWidth: CGFloat?
    
    @objc private func tappedButton(_ sender: UIButton) {
        delegate?.buttonAction()
    }

    public init(title: String, backgroundColor: UIColor = Color.primaryRedBase) {
        super.init(frame: .zero)
        setupButton(title: title,
                    icon: nil,
                    iconPosition: nil,
                    backgroundColor: backgroundColor)
    }
    
    public init(title: String, icon: UIImage, iconPosition: IconPosition, backgroundColor: UIColor = Color.primaryRedBase) {
        super.init(frame: .zero)
        setupButton(title: title,
                    icon: icon,
                    iconPosition: iconPosition,
                    backgroundColor: backgroundColor)
    }
    
    public init(title: String, width: CGFloat, backgroundColor: UIColor = Color.primaryRedBase) {
        super.init(frame: .zero)
        setupButton(title: title,
                    icon: nil,
                    iconPosition: nil,
                    backgroundColor: backgroundColor)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupButton(title: String,
                             icon: UIImage?,
                             iconPosition: IconPosition?,
                             backgroundColor: UIColor) {
        
        var config = UIButton.Configuration.plain()
        
        var attributes = AttributeContainer()
        attributes.font = Typography.subHeading
        config.attributedTitle = AttributedString(title, attributes: attributes)
        
        config.baseForegroundColor = Color.gray800
        config.background.backgroundColor = backgroundColor
        config.background.cornerRadius = Metric.medium
        config.cornerStyle = .fixed
        config.contentInsets = .zero
        
        if let icon, let iconPosition {
            config.image = icon.withRenderingMode(.alwaysTemplate)
            config.imagePadding = Metric.tiny
            config.imagePlacement = iconPosition == .leading ? .leading : .trailing
        }
        
        configuration = config
        
        addTarget(self, action: #selector(tappedButton), for: .touchUpInside)
    }
}
