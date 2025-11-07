//
//  SectionHeaderReusableView.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 6.11.2025.
//

import UIKit

final class SectionHeaderReusableView: UICollectionReusableView {
    
    static let identifier: String = "SectionHeaderReusableView"
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        label.textColor = .obsidianGray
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

extension SectionHeaderReusableView {
    
    func configure(with section: HomeSectionType?) {
        
        titleLabel.text = section?.title
        
    }
    
}

private extension SectionHeaderReusableView {
    
    func setUpReusableView() {
        
        addSubview(titleLabel)
                
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor),
            
        ])
        
    }
    
}
