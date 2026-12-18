//
//  APIConstants.swift
//  Explorely
//
//  Created by Bhavya on 10/12/26.
//

import Foundation

enum EndPoint: String {
    
    case destinationCategories = "destination_categories"
    case destinations
    case favorites
    case profiles
//    case filterOptions = "destination_filter_options"
    case filterOptions = "get_destination_filter_data"
    case createBooking = "create_booking"
    case bookings = "bookings"
    case uploadProfileImage = "avatars"
}
