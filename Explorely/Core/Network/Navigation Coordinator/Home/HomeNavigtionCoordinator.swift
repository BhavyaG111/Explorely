//
//  HomeNavigtionCoordinator.swift
//  Explorely
//
//  Created by Bhavya on 06/12/26.
//

import Foundation
import SwiftUI

enum HomeRoute: Hashable {
  
    case notifications
    case search
    case filters(model: FilterModel)
    case destinationDetails(id: UUID, details: DestinationModel?)
    case booking(destination: DestinationModel)
    case editProfile
    case settings
    case paymentMethod
    case terms(type: WebViewType)
    case contactUs
    case changePassword
    case bookingList
    case bookingDetails(bookingModel: BookingModel, destination: DestinationModel)
}

@MainActor
@Observable class HomeNavigtionCoordinator {
    
    var selectedTab: TabViewItems = .home
    
    var explorePath: [HomeRoute] = []
    var FavoritePath: [HomeRoute] = []
    var savedPath: [HomeRoute] = []
    var profilePath: [HomeRoute] = []
    
    func pushVC(_ vc: HomeRoute) {
        switch selectedTab {
        case .home: explorePath.append(vc)
        case .Favorite: FavoritePath.append(vc)
        case .saved: savedPath.append(vc)
        case .profile: profilePath.append(vc)
        }
    }
    
    func popVC() {
        switch selectedTab {
        case .home:
            if !explorePath.isEmpty {
                explorePath.removeLast()
            }
        case .Favorite:
            if !FavoritePath.isEmpty {
                FavoritePath.removeLast()
            }
        case .saved:
            if !savedPath.isEmpty {
                savedPath.removeLast()
            }
        case .profile:
            if !profilePath.isEmpty {
                profilePath.removeLast()
            }
        }
    }
    
    func popToRoot() {
        switch selectedTab {
        case .home: explorePath.removeAll()
        case .Favorite: FavoritePath.removeAll()
        case .saved: savedPath.removeAll()
        case .profile: profilePath.removeAll()
        }
    }
    
    func popToVC(_ route: HomeRoute) {
        
    }
}

