//
//  HomeTabViewModel.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import Foundation
import SwiftUI

@Observable class HomeTabViewModel {
    
    // MARK: - PROPERTIES
    var selectedTab: TabViewItems = .home
    var filterOptionModel: FilterModel = FilterModel()
    private(set) var filterRepository: FilterRepository
    let homeViewModel = HomeViewModel(repository: HomeRepository(), filterOptionModel: FilterModel())
    let favViewModel = FavoriteViewModel()
    
    // MARK: - INIT Function
    init(filterRepository: FilterRepository) {
        self.filterRepository = filterRepository
        Task {
           await apiGetDestinationFilters()
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension HomeTabViewModel {
    
    
    
}

// MARK: - API FUNCTIONS
extension HomeTabViewModel {
    
    private func apiGetDestinationFilters() async {
        do {
            filterOptionModel = try await filterRepository.filterOptions()
            homeViewModel.updateFilterModel(filterOptionModel: filterOptionModel)
            favViewModel.updateFilterModel(filterOptionModel: filterOptionModel)
        } catch {
            print("Error in \(#function) :", error.localizedDescription)
        }
    }
}
