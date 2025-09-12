//
//  BusSelectionViewController.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import UIKit

class BusSelectionViewController: UIViewController {
    
    weak var coordinator: AppNavigationCoordinator?
    
    init(coordinator: AppNavigationCoordinator?) {
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    

}
