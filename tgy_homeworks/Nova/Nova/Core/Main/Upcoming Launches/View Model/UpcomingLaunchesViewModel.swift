//
//  UpcomingLaunchesViewModel.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import Foundation

protocol UpcomingLaunchesViewModelProtocol {
    func numberOfRowsInSection() -> Int
    func upcomingLaunchCellItem(for row: Int) -> UpcomingLaunchModel?
    
}

final class UpcomingLaunchesViewModel: UpcomingLaunchesViewModelProtocol {
    
    private let upcomingLaunches: UpcomingLaunchesModel?
    
    init(upcomingLaunches: UpcomingLaunchesModel?) {
        self.upcomingLaunches = upcomingLaunches
    }
    
    func numberOfRowsInSection() -> Int {
        upcomingLaunches?.results?.count ?? 0
    }
    
    func upcomingLaunchCellItem(for row: Int) -> UpcomingLaunchModel? {
        upcomingLaunches?.results?[row]
    }
    
}
