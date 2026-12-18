//
//  DestinationRepository.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import Foundation
import Supabase

protocol DestinationRepositoryProtocol {
    
    func fetchExploreDestination() async throws -> [DestinationModel]
    func fetchWelcomeDestination() async throws -> [DestinationModel]
}

struct DestinationRepository : DestinationRepositoryProtocol {
    
    private let client: SupabaseClient
    
    init(client: SupabaseClient = SupabaseDBManager.shared.client) {
        self.client = client
    }
    
    func fetchExploreDestination() async throws -> [DestinationModel] {
        var arrDestinations: [DestinationModel]  = []
        let response = try await client.from(EndPoint.destinations.rawValue)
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
    
    func fetchWelcomeDestination() async throws -> [DestinationModel] {
        var arrDestinations: [DestinationModel]  = []
        let response = try await client.from(EndPoint.destinations.rawValue)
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
                category:destination_categories(
                    id,
                    name,
                    description
                )
            """)
            .limit(4)
            .execute()
        arrDestinations = try JSONDecoder().decode([DestinationModel].self, from: response.data)
        return arrDestinations
    }
}

