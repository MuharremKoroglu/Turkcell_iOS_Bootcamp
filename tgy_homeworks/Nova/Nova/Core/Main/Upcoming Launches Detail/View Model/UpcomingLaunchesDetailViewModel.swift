//
//  UpcomingLaunchesDetailViewModel.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import Foundation
import NetworkKit

protocol UpcomingLaunchesDetailViewModelDelegate: AnyObject {
    func didFinishedFetchingData()
    func showLoadingView()
    func hideLoadingView()
    func anErrorOccurred()
}

protocol UpcomingLaunchesDetailViewModelProtocol {
    
    var upcomingLaunchDetail: UpcomingLaunchModel? { get }
    
    var delegate: UpcomingLaunchesDetailViewModelDelegate? { get set }
    
    func fetchData() async
    func numberOfSections() -> Int
    func numberOfRowsInSection() -> Int
    func titleForHeaderInSection(for section: Int) -> String?
    
    func overViewSectionDataSource() -> UpcomingLaunchModel?
    
}

final class UpcomingLaunchesDetailViewModel: UpcomingLaunchesDetailViewModelProtocol {
    
    weak var delegate: UpcomingLaunchesDetailViewModelDelegate?
    
    private(set) var upcomingLaunchDetail: UpcomingLaunchModel?
    
    private let networkService: NetworkServiceProtocol
    private let launchID: String
    
    init(
        networkService: NetworkServiceProtocol,
        launchID: String
    ) {
        self.networkService = networkService
        self.launchID = launchID
    }
    
    @MainActor
    func fetchData() async {
        
        delegate?.showLoadingView()
        
        do {
            
            upcomingLaunchDetail = try await networkService.performRequest(request: RequestService.upcomingLaunch(id: launchID)
            )
            
            delegate?.hideLoadingView()
            
            delegate?.didFinishedFetchingData()
            
        } catch {
            
            delegate?.hideLoadingView()
            
            delegate?.anErrorOccurred()
            
            print("Data could not be retrieved: \(error)")
                        
        }
        
    }
    
    func numberOfSections() -> Int {
        UpcomingLaunchDetailSectionType.allCases.count
    }
    
    func numberOfRowsInSection() -> Int {
        1
    }
    
    func titleForHeaderInSection(for section: Int) -> String? {
        UpcomingLaunchDetailSectionType.allCases[section].sectionTitle
    }
    
    func overViewSectionDataSource() -> UpcomingLaunchModel? {
        upcomingLaunchDetail
    }
    
}
