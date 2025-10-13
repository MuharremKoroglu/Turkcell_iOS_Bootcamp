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
    func heightForHeaderInSection(for section: Int) -> CGFloat
    
    func overViewSectionDataSource() -> UpcomingLaunchModel?
    func providerSectionDataSource() -> LaunchServiceProviderModel?
    func rocketSectionDataSource() -> LaunchRocketModel?
    func missionSectionDataSource() -> LaunchMissionModel?
    func padSectionDataSource() -> LaunchPadModel?
    func programSectionDataSource() -> LaunchProgramModel?
    func missionPatchSectionDataSource() -> MissionModel?
    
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
    
    func heightForHeaderInSection(for section: Int) -> CGFloat {
        
        if titleForHeaderInSection(for: section) == nil {
            return 0
        }
        
        return 44
    }
    
    func overViewSectionDataSource() -> UpcomingLaunchModel? {
        upcomingLaunchDetail
    }
    
    func providerSectionDataSource() -> LaunchServiceProviderModel? {
        upcomingLaunchDetail?.provider
    }
    
    func rocketSectionDataSource() -> LaunchRocketModel? {
        upcomingLaunchDetail?.rocket
    }
    
    func missionSectionDataSource() -> LaunchMissionModel? {
        upcomingLaunchDetail?.mission
    }
    
    func padSectionDataSource() -> LaunchPadModel? {
        upcomingLaunchDetail?.pad
    }
    
    func programSectionDataSource() -> LaunchProgramModel? {
        upcomingLaunchDetail?.program?.first
    }
    
    func missionPatchSectionDataSource() -> MissionModel? {
        upcomingLaunchDetail?.missionPatch?.first
    }
    
}
