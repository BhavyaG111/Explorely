//
//  WelcomeViewModel.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import Foundation

@Observable class WelcomeViewModel {
 
    // MARK: - PROPERTIES
    private let repository: any DestinationRepositoryProtocol
    private(set) var arrDestinations: [DestinationModel] = []
    private(set) var isLoading: Bool = false
    private(set) var errorMessge: String? = nil
    
    // MARK: - INIT Function
    init(repository: any DestinationRepositoryProtocol) {
        self.repository = repository
        Task {
            await apiGetExploreDestnations()
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension WelcomeViewModel {
    
    func setLoading(loading: Bool, msg: String?) {
        isLoading = loading
        errorMessge = msg
    }
}

// MARK: - API FUNCTIONS
extension WelcomeViewModel {
    
    func apiGetExploreDestnations() async {
        setLoading(loading: true, msg: "")
        do {
            arrDestinations = try await repository.fetchWelcomeDestination()
            setLoading(loading: false, msg: "")
        } catch {
            setLoading(loading: false, msg: error.localizedDescription)
            print("Error while fetching welcome destinations: \(error.localizedDescription)")
        }
    }
}
