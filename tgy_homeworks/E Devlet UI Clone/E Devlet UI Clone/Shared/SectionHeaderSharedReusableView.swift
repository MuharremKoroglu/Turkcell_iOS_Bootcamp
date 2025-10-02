//
//  WelcomeSectionHeaderReusableView.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 1.10.2025.
//

import UIKit

class SectionHeaderSharedReusableView: UICollectionReusableView {
    
    static let identifier: String = "SectionHeaderSharedReusableView"
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpReusableView()
        setUpConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
        
}

extension SectionHeaderSharedReusableView {
    
    func configure(with section: Section) {
        
        titleLabel.text = section.title
        
        switch section.type {
        case .welcome:
            titleLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
            titleLabel.textColor = .systemGray
        default:
            titleLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
            titleLabel.textColor = .label
        }
        
    }
    
}

private extension SectionHeaderSharedReusableView {
    
    func setUpReusableView() {
        
        addSubview(titleLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor),
            
        ])
        
    }
    
}
