//
//  UITabBarWith6TabsController.swift
//  Mon Sep 1
//
//  Created by Muharrem Köroğlu on 2.09.2025.
//

import UIKit

class CustomTabBarController: UIViewController {
    
    private let containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let tabBarStack: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private var currentVC: UIViewController?
    private var tabItems: [UIStackView] = []
    private let appColor = UIColor.systemBlue
    
    private let viewControllers: [UIViewController] = [
        UINavigationController(rootViewController: HomeViewController()),
        UINavigationController(rootViewController: MessagesViewController()),
        UINavigationController(rootViewController: SearchViewController()),
        UINavigationController(rootViewController: ProfileViewController()),
        UINavigationController(rootViewController: SettingsViewController()),
        UINavigationController(rootViewController: MoreViewController())
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupUI()
        setUpConstraints()
        setUpTabItems()
        
        switchToViewController(index: 0)
        updateTabColors(selectedIndex: 0)
    }
    
}

private extension CustomTabBarController {
    
    func setupUI() {
        
        view.addSubview(containerView)
        
        view.addSubview(tabBarStack)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: view.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -70),
            
            tabBarStack.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabBarStack.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabBarStack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            tabBarStack.heightAnchor.constraint(equalToConstant: 50)
        ])
        
    }
    
    func setUpTabItems() {
        
        let iconsAndTitles = [
            ("house.fill", "Home"),
            ("magnifyingglass", "Search"),
            ("person.crop.circle", "Profile"),
            ("message.fill", "Messages"),
            ("gearshape.fill", "Settings"),
            ("ellipsis", "More")
        ]
        
        for (index, icon) in iconsAndTitles.enumerated() {
            let tab = createTabItem(icon: icon.0, title: icon.1, tag: index)
            tabBarStack.addArrangedSubview(tab)
            tabItems.append(tab)
        }
        
    }
    
    func createTabItem(icon: String, title: String, tag: Int) -> UIStackView {
        let imageView = UIImageView(image: UIImage(systemName: icon))
        imageView.tintColor = .systemGray
        imageView.contentMode = .scaleAspectFit
        
        let label = UILabel()
        label.text = title
        label.font = UIFont.systemFont(ofSize: 10)
        label.textColor = .systemGray
        
        let stack = UIStackView(arrangedSubviews: [imageView, label])
        stack.axis = .vertical
        stack.alignment = .center
        stack.tag = tag
        stack.isUserInteractionEnabled = true
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(tabTapped(_:)))
        stack.addGestureRecognizer(tap)
        
        return stack
    }
    
    func switchToViewController(index: Int) {
        if let current = currentVC {
            current.willMove(toParent: nil)
            current.view.removeFromSuperview()
            current.removeFromParent()
        }
        
        let newVC = viewControllers[index]
        addChild(newVC)
        containerView.addSubview(newVC.view)
        newVC.view.frame = containerView.bounds
        newVC.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        newVC.didMove(toParent: self)
        
        currentVC = newVC
    }
    
    func updateTabColors(selectedIndex: Int) {
        for (index, stack) in tabItems.enumerated() {
            guard let imageView = stack.arrangedSubviews[0] as? UIImageView,
                  let label = stack.arrangedSubviews[1] as? UILabel else { continue }
            
            if index == selectedIndex {
                imageView.tintColor = appColor
                label.textColor = appColor
            } else {
                imageView.tintColor = .systemGray
                label.textColor = .systemGray
            }
        }
    }
    
    @objc func tabTapped(_ gesture: UITapGestureRecognizer) {
        guard let tappedStack = gesture.view as? UIStackView else { return }
        let index = tappedStack.tag
        switchToViewController(index: index)
        updateTabColors(selectedIndex: index)
    }
    
}
