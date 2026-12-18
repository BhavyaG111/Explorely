//
//  MockingDestinationRepository.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import Foundation

struct MockingDestinationRepository: DestinationRepositoryProtocol {
    
    func fetchWelcomeDestination() async throws -> [DestinationModel] {
        return DestinationModel.arrSampleDestination
    }
    
    func fetchExploreDestination() async throws -> [DestinationModel] {
        return DestinationModel.arrSampleDestination
    }
        
}
