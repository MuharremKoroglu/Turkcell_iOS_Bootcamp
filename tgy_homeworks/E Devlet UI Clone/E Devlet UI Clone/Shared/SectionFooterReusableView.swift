//
//  SectionFooterReusableView.swift
//  E Devlet UI Clone
//
//  Created by Muharrem Köroğlu on 2.10.2025.
//

import UIKit

class SectionFooterSharedReusableView: UICollectionReusableView {
    
    static let identifier: String = "SectionFooterSharedReusableView"
    
    private let seperatorView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .separator
        return view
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

private extension SectionFooterSharedReusableView {
    
    func setUpReusableView() {
        
        addSubview(seperatorView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            seperatorView.leadingAnchor.constraint(equalTo: leadingAnchor),
            seperatorView.trailingAnchor.constraint(equalTo: trailingAnchor),
            seperatorView.bottomAnchor.constraint(equalTo: bottomAnchor),
            seperatorView.heightAnchor.constraint(equalToConstant: 1),
            
        ])
        
    }
    
}
