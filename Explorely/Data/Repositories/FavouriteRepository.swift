//
//  FavoriteRepository.swift
//  Explorely
//
//  Created by Bhavya on 10/12/26.
//

import Foundation
import Supabase

protocol ProtocolFavoriteRepository {
    
    func addToFavorites(destinationId: UUID) async throws
    func removeFromFavorites(destinationId: UUID) async throws

    func getFavoriteDestinations() async throws -> [DestinationModel]
    func fetchFavoriteIds() async throws -> [UUID]
}

class FavoriteRepository: ProtocolFavoriteRepository {

    private let client: SupabaseClient
    
    init(client: SupabaseClient = SupabaseDBManager.shared.client) {
        self.client = client
    }
    
    func getCurrentUserId() async throws -> UUID {
        try await client.auth.session.user.id
    }
    
    func addToFavorites(destinationId: UUID) async throws {
        let userId = try await getCurrentUserId()
        let favModel = FavoriteModel(userID: userId, destinationID: destinationId)
        try await client.from(EndPoint.favorites.rawValue)
            .insert(favModel)
            .execute()
    }
    
    func removeFromFavorites(destinationId: UUID) async throws {
        let userId = try await getCurrentUserId()
        try await client.from(EndPoint.favorites.rawValue)
            .delete()
            .eq("user_id", value: userId)
            .eq("destination_id", value: destinationId)
            .execute()
    }
    
    func fetchFavoriteIds() async throws -> [UUID] {
        let userId = try await getCurrentUserId()
        let response = try await client.from(EndPoint.favorites.rawValue)
            .select()
            .eq("user_id", value: userId)
            .execute()
        return (try JSONDecoder().decode([FavoriteModel].self, from: response.data)).map { $0.destinationID }
    }
    
    func getFavoriteDestinations() async throws -> [DestinationModel] {
        let userId = try await getCurrentUserId()
        let response: [FavoriteDestinationsModel] = try await client
            .from("favorites")
            .select("""
                     destination:destinations(
                         id,
                         name,
                         country,
                         description,
                         image_url,
                         price,
                         person,
                         ratings,
                         coordinates,
                         is_featured,
                         activities,
                         best_seasons,
                         category:destination_categories(
                             id,
                             name,
                             description
                         )
                     )
                 """)
            .eq("user_id", value: userId)
            .execute()
            .value
        
        return response.map {
            var data = $0.destination
            data.isFav = true
            return data
        }
    }
}
