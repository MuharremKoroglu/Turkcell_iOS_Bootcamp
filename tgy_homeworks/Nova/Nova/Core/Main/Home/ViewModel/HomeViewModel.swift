//
//  HomeViewModel.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 8.10.2025.
//

import Foundation
import NetworkKit

protocol HomeViewModelDelegate: AnyObject {
    func didFinishedFetchingData()
    func showLoadingView()
    func hideLoadingView()
    func anErrorOccurred()
}

protocol HomeViewModelProtocol {
    
    var news: NewsModel? { get }
    var upcomingLaunches: UpcomingLaunchesModel? { get }
    var missions: MissionsModel? { get }
    var astronauts: AstronautsModel? { get }
    var upcomingEvents: UpcomingEventsModel? { get }
    
    var delegate: HomeViewModelDelegate? { get set }
    
    func fetchData() async
    func newsItems() -> [HomeItemType]
    func upcomingLaunchItem() -> HomeItemType?
    func missionsItem() -> [HomeItemType]
    func astronautsItem() -> [HomeItemType]
    func upcomingEventsItem() -> [HomeItemType]
}

final class HomeViewModel: HomeViewModelProtocol {
    
    weak var delegate: HomeViewModelDelegate?
    
    private(set) var news: NewsModel?
    private(set) var upcomingLaunches: UpcomingLaunchesModel?
    private(set) var missions: MissionsModel?
    private(set) var astronauts: AstronautsModel?
    private(set) var upcomingEvents: UpcomingEventsModel?
    
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    @MainActor
    func fetchData() async {
        
        delegate?.showLoadingView()
        
        do {
            
            news = try await networkService.performRequest(
                request: RequestService.news(limit: 5)
            )
            
            upcomingLaunches = try await networkService.performRequest(
                request: RequestService.upcomingLaunches(limit: 10)
            )
            
            //print("Upcoming Launches: \(upcomingLaunches)")
            
            missions = try await networkService.performRequest(
                request: RequestService.missions(limit: 5)
            )
            
            astronauts = try await networkService.performRequest(
                request: RequestService.astronauts(limit: 6)
            )
            
            upcomingEvents = try await networkService.performRequest(
                request: RequestService.upcomingEvents(limit: 3)
            )
            
            delegate?.hideLoadingView()
            
            delegate?.didFinishedFetchingData()
            
        } catch {
            
            delegate?.hideLoadingView()
            
            delegate?.anErrorOccurred()
            
            print("Data could not be retrieved: \(error)")
                        
        }
        
    }
    
    func newsItems() -> [HomeItemType] {
        
        guard let news else { return [] }
        
        return news.results?.map({ HomeItemType.latestNews($0)}) ?? []
    }
    
    func upcomingLaunchItem() -> HomeItemType? {
        
        guard let upcomingLaunches else { return nil }
        
        return upcomingLaunches.results?.first.map({HomeItemType.upcomingLaunches($0)})
    }
    
    func missionsItem() -> [HomeItemType] {
        
        guard let missions else { return [] }
        
        return missions.results?.map({ HomeItemType.missions($0)}) ?? []
    }
    
    func astronautsItem() -> [HomeItemType] {
        
        guard let astronauts else { return [] }
        
        return astronauts.results?.map({ HomeItemType.astronauts($0)}) ?? []
    }
    
    func upcomingEventsItem() -> [HomeItemType] {
        
        guard let upcomingEvents else { return [] }
        
        return upcomingEvents.results?.map({ HomeItemType.upcomingEvents($0)}) ?? []
    }

    
}
