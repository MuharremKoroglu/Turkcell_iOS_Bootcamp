//
//  TabBarItemView.swift
//  Mon Sep 1
//
//  Created by Muharrem Köroğlu on 2.09.2025.
//

import UIKit

class TabBarItemView: UIView {

    var onTap: ((Int) -> Void)?
    
    private let item: UITabBarItem
    private let index: Int
    
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 10, weight: .medium)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var isSelected: Bool = false {
        didSet {
            let color = isSelected ? UIColor.systemBlue : UIColor.gray
            iconImageView.tintColor = color
            titleLabel.textColor = color
        }
    }

    init(with item: UITabBarItem, at index: Int) {
        self.item = item
        self.index = index
        super.init(frame: .zero)
        setupUI()
        setupTapGesture()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension TabBarItemView {
    
    private func setupUI() {

        let stackView = UIStackView(arrangedSubviews: [iconImageView, titleLabel])
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            iconImageView.heightAnchor.constraint(equalToConstant: 28),
            iconImageView.widthAnchor.constraint(equalToConstant: 28)
        ])
        
        iconImageView.image = item.image
        titleLabel.text = item.title
    }
    
    func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        self.addGestureRecognizer(tapGesture)
    }
    
    @objc func handleTap() {
        onTap?(index)
    }
    
}
