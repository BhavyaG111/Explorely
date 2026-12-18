//
//  FilterRepository.swift
//  Explorely
//
//  Created by Bhavya on 11/12/26.
//

import Foundation
import Supabase

protocol FilterRepositoryProtocol {
    
    func filterOptions() async throws -> FilterModel
}

struct FilterRepository: FilterRepositoryProtocol {
    
    private let client: SupabaseClient
    
    init(client: SupabaseClient = SupabaseDBManager.shared.client) {
        self.client = client
    }
    
    func filterOptions() async throws -> FilterModel {
        let response = try await client
            .rpc(EndPoint.filterOptions.rawValue) // running query instead of getting data directly from the Table
            .execute()
        return try JSONDecoder().decode(FilterModel.self, from: response.data)
    }
}
