//
//  FavoriteModel.swift
//  Explorely
//
//  Created by Bhavya on 10/12/26.
//

import Foundation


struct FavoriteModel: Codable, Hashable {
    
    let userID: UUID
    let destinationID: UUID

    enum CodingKeys: String, CodingKey {
        case userID = "user_id"
        case destinationID = "destination_id"
    }
    
}

struct FavoriteDestinationsModel: Decodable {
    let destination: DestinationModel
}
