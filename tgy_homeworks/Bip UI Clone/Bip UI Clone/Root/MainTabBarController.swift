//
//  MainTabBarController.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import UIKit

final class MainTabBarController: UITabBarController {

	override func viewDidLoad() {
		super.viewDidLoad()
		configureTabs()
	}

	private func configureTabs() {
        
        let status = UINavigationController(
            rootViewController: StatusViewController()
        )
        
        let chats = UINavigationController(
            rootViewController: ChatsViewController()
        )
        
        let calls = UINavigationController(
            rootViewController: CallsViewController()
        )
        
        let channels = UINavigationController(
            rootViewController: ChannelsViewController()
        )
        
        let more = UINavigationController(
            rootViewController: MoreViewController()
        )
        
        status.tabBarItem = UITabBarItem(
            title: "Status",
            image: UIImage(
                systemName: "circle.dashed"
            ),
            selectedImage: UIImage(
                systemName: "circle.dashed"
            )
        )
        
        chats.tabBarItem = UITabBarItem(
            title: "Chats",
            image: UIImage(
                systemName: "message"
            ),
            selectedImage: UIImage(
                systemName: "message.fill"
            )
        )
        
        calls.tabBarItem = UITabBarItem(
            title: "Calls",
            image: UIImage(
                systemName: "phone"
            ),
            selectedImage: UIImage(
                systemName: "phone.fill"
            )
        )
        
        channels.tabBarItem = UITabBarItem(
            title: "Channels",
            image: UIImage(
                systemName: "bubble.left.and.bubble.right"
            ),
            selectedImage: UIImage(
                systemName: "bubble.left.and.bubble.right.fill"
            )
        )
        
        more.tabBarItem = UITabBarItem(
            title: "More",
            image: UIImage(
                systemName: "ellipsis.circle"
            ),
            selectedImage: UIImage(
                systemName: "ellipsis.circle.fill"
            )
        )
        
        viewControllers = [
            status,
            chats,
            calls,
            channels,
            more
        ]
        
        selectedIndex = 1
        
	}
}
