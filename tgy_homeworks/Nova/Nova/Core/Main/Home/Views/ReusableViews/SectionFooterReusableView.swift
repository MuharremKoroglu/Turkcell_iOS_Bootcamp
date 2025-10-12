//
//  NewsSectionFooterView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import UIKit

final class SectionFooterReusableView: UICollectionReusableView {
    
    static var identifier: String = "SectionFooterReusableView"
    
    private let pageControl: UIPageControl = {
        let pageControl = UIPageControl()
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        pageControl.currentPage = 0
        pageControl.pageIndicatorTintColor = .systemGray4
        pageControl.currentPageIndicatorTintColor = .starGlow
        pageControl.backgroundStyle = .minimal
        pageControl.allowsContinuousInteraction = false
        return pageControl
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

extension SectionFooterReusableView {
    
    func configure(numberOfPages: Int) {
        pageControl.numberOfPages = numberOfPages
    }
    
    func updateCurrentPage(to page: Int) {
        pageControl.currentPage = page
    }

}

private extension SectionFooterReusableView {
    
    func setUpReusableView() {
        
        addSubview(pageControl)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            pageControl.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            pageControl.centerXAnchor.constraint(equalTo: centerXAnchor),
            
        ])
        
    }
}
