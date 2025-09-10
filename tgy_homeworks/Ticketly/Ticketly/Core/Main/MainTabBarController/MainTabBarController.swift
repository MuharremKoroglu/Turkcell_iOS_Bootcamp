//
//  MainTabBarController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 11.09.2025.
//

import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()

        setUpTabBarController()
    }

}

private extension MainTabBarController {
    
    func setUpTabBarController() {
        
        let homeViewController = HomeViewController()
        let ticketsViewController = TicketsViewController()
        let profileViewController = ProfileViewController()
                
        let homeNavigationController = UINavigationController(rootViewController: homeViewController)
        let ticketsNavigationController = UINavigationController(rootViewController: ticketsViewController)
        let profileNavigationController = UINavigationController(rootViewController: profileViewController)
        
        homeNavigationController.tabBarItem = UITabBarItem(
            title: "Home",
            image: UIImage(systemName: "house"),
            tag: 0
        )
        
        ticketsNavigationController.tabBarItem = UITabBarItem(
            title: "Tickets",
            image: UIImage(systemName: "ticket"),
            tag: 1
        )
        
        profileNavigationController.tabBarItem = UITabBarItem(
            title: "Profile",
            image: UIImage(systemName: "person"),
            tag: 2
        )
        
        viewControllers = [
            homeNavigationController,
            ticketsNavigationController,
            profileNavigationController
        ]

    }

}
