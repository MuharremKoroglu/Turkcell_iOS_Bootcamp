//
//  HomeItemtype.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 9.10.2025.
//

import Foundation

nonisolated enum HomeItemType: Hashable {
    
    case latestNews(NewsResultModel)
    case upcomingLaunches(UpcomingLaunchModel)
    case missions(MissionModel)
    case astronauts(AstronautModel)
    case upcomingEvents(UpcomingEventModel)
    
}
