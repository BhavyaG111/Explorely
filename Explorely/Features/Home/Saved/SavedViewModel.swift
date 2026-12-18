//
//  SavedViewModel.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import Foundation

@Observable class SavedViewModel {
 
    // MARK: - PROPERTIES
    var arrSavedTrips: [DestinationModel] = [DestinationModel.sampleDestination]
    var searchText: String = ""
    var isSearchEnable: Bool = false
    var isLoading: Bool = true
    var arrFilteredTrips: [DestinationModel] {
        if searchText.isEmpty {
            return arrSavedTrips
        } else {
            return arrSavedTrips.filter { $0.name.lowercased().contains(searchText.lowercased())  }
        }
    }
    
    // MARK: - INIT Function
    init() {
        Task {
            await apiSavedTrips()
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension SavedViewModel {
    
}

// MARK: - API FUNCTIONS
extension SavedViewModel {
    
    private func apiSavedTrips() async {
        isLoading = false
    }
}
