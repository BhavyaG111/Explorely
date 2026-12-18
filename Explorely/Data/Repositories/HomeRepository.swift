//
//  HomeRepository.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import Foundation
import Supabase

protocol HomeRepositoryProtocol {
    
    func getDestinationCategories() async throws -> [DestinationCategory]
    func getPopularDestinations() async throws -> [DestinationModel]
    
}

struct HomeRepository: HomeRepositoryProtocol {
    
    private let client: SupabaseClient
    
    init(client: SupabaseClient = SupabaseDBManager.shared.client) {
        self.client = client
    }
    func getPopularDestinations() async throws -> [DestinationModel] {
        var arrDestinations: [DestinationModel]  = []
        let response = try await client
            .from(EndPoint.destinations.rawValue)
            .select("""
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
            """)
            .execute()
        
        arrDestinations = try JSONDecoder().decode([DestinationModel].self, from: response.data)
        return arrDestinations
        //         throw ValidationError.emptyField
    }
    
    func getDestinationCategories() async throws -> [DestinationCategory] {
        var arrCategories = [DestinationCategory]()
        let response = try await client.from(EndPoint.destinationCategories.rawValue).execute()
        arrCategories = try JSONDecoder().decode([DestinationCategory].self, from: response.data)
        return arrCategories
    }
}
