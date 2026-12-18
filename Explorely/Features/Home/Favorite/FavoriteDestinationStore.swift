//
//  FavoriteDestinationStore.swift
//  Explorely
//
//  Created by Bhavya on 11/12/26.
//

import Foundation
import Supabase

@MainActor
@Observable class FavoriteDestinationStore {
    
    private let repository: FavoriteRepository
    private(set) var arrFavIds: Set<UUID> = Set<UUID>()
    private(set) var arrFavDestinations: [DestinationModel] = []
    var isLoading: Bool = false
    var isAlertPresented: Bool = false
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")

    init(repository: FavoriteRepository) {
        self.repository = repository
        Task {
            await getFavoriteIDs()
        }
    }
    
    // MARK: - Set Up Alert
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
    
    func getFavDestinations() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            arrFavDestinations =  try await repository.getFavoriteDestinations()
        } catch {
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
    
    func getFavoriteIDs() async {
        do {
            let arrIDs = try await repository.fetchFavoriteIds()
            arrFavIds = Set(arrIDs)
        } catch {
            print("Error in \(#function) : ", error.localizedDescription)
        }
    }
    
    func isFavDestination(destinationId: UUID) -> Bool {
        return arrFavIds.contains(destinationId)
    }
    
    func addRemoveFromFav(destination: DestinationModel) {
        let isAlreadyFav = isFavDestination(destinationId: destination.id)
        if destination.isFav ?? false { // Add to fav
            if isAlreadyFav { return } // Avoid duplicay
            Task {
                await addToFav(destinationId: destination.id)
            }
        } else { // Remove from fav
            Task {
                await removeFromFav(destinationId: destination.id)
            }
        }
    }
    
    func addToFav(destinationId: UUID) async {
        do {
            try await repository.addToFavorites(destinationId: destinationId)
            arrFavIds.insert(destinationId)
        } catch {
            print("Error in \(#function) : ", error.localizedDescription)
        }
    }
    
    func removeFromFav(destinationId: UUID) async {
        do {
            try await repository.removeFromFavorites(destinationId: destinationId)
            if let indexToBeRemoved = arrFavIds.firstIndex(where: { $0 == destinationId }) {
                arrFavIds.remove(at: indexToBeRemoved)
            }
        } catch {
            print("Error in \(#function) : ", error.localizedDescription)
        }
    }
}
