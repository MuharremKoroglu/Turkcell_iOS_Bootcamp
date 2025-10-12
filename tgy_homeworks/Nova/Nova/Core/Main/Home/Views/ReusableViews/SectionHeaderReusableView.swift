//
//  SectionHeaderSharedReusableView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import UIKit

protocol SectionHeaderReusableViewDelegate: AnyObject {
    func didTappedSeeAllButton(_ view: UICollectionReusableView)
}

final class SectionHeaderReusableView: UICollectionReusableView {
    
    static let identifier: String = "SectionHeaderReusableView"
    
    weak var delegate: SectionHeaderReusableViewDelegate?
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        label.textColor = .white
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var seeAllButton: UIButton = {
        var config = UIButton.Configuration.plain()
        config.title = "All"
        let symbolConfig = UIImage.SymbolConfiguration(pointSize: 16, weight: .semibold, scale: .default)
        config.preferredSymbolConfigurationForImage = symbolConfig
        config.image = UIImage(systemName: "chevron.right")
        config.image?.withTintColor(.lightGray)
        config.imagePlacement = .trailing
        config.imagePadding = 4
        config.attributedTitle = AttributedString("All", attributes: .init([
            .font: UIFont.systemFont(ofSize: 16, weight: .bold),
            .foregroundColor: UIColor.lightGray
        ]))
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tintColor = .systemGray
        button.isHidden = true
        button.addTarget(self, action: #selector(didTappedAllUpcomingLaunchesButton), for: .touchUpInside)
        return button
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
        
        if section == .upcomingLaunches {
            seeAllButton.isHidden = false
        } else {
            seeAllButton.isHidden = true
        }
        
    }
    
}

private extension SectionHeaderReusableView {
    
    func setUpReusableView() {
        
        addSubViews(
            titleLabel,
            seeAllButton
        )
                
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: seeAllButton.leadingAnchor, constant: -8),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            seeAllButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            seeAllButton.trailingAnchor.constraint(equalTo: trailingAnchor),
            
        ])
        
    }
    
    @objc func didTappedAllUpcomingLaunchesButton () {
        delegate?.didTappedSeeAllButton(self)
    }
    
}
