//
//  AppConstants.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import Foundation
import SwiftUI


enum Result {
    case success
    case error(msg: String)
}

enum AlertType {
    case success
    case error
    case info
    case permission
    
    var title: String {
        switch self {
        default: return ""
        }
    }
}

enum TabViewItems: Int, Hashable {
    case home = 1
    case Favorite = 2
    case saved = 3
    case profile = 4
    
    var imageName: String {
        switch self {
        case .home: return "house"
        case .Favorite: return "heart"
        case .saved: return "book"
        case .profile: return "person"
        }
    }
    
    var title: String {
        switch self {
        case .home: return "Discover"
        case .Favorite: return "Favorite"
        case .saved: return "Saved"
        case .profile: return ""
        }
    }
}

enum AppUserType {
    case guest
    case loggedIn
}

enum WebViewType {
    case privacy
    case terms
    
    var url: String {
        switch self {
        case .privacy: return "https://www.swift.org"
        case .terms : return "https://www.lipsum.com"
        }
    }
    
    var title: String {
        switch self {
        case .privacy: return "Privacy Policy"
        case .terms : return "Terms & Conditions"
        }
    }
}

enum BookingStep: Int, Hashable, CaseIterable {
    
    case booking = 1
    case travellerDetails = 2
    case summary = 3
    case confirmation = 4
    
        var value: Int {
        switch self {
        case .booking: return 1
        case .travellerDetails: return 2
        case .summary: return 3
        case .confirmation: return 4
        }
    }
}

enum ValidationError: LocalizedError  {
    case emptyField(fieldName: String)
    case invalid(fieldName: String)
    case invalidTravellerCount
    case invalidStartDate
    case invalidEndDate
    
    var errorDescription: String? {
        
        switch self {
            
        case .emptyField(let fieldName):
            return "Please enter \(fieldName)."
            
        case .invalid(let fieldName):
            return "Please enter valid \(fieldName)."
                        
        case .invalidTravellerCount:
            return "Please select at least one traveller."
            
        case .invalidStartDate:
            return "Travel date cannot be in the past."
            
        case .invalidEndDate:
            return "Return date must be after the departure date."
        }
    }
}

enum DateFormat: String  {
    
    case yyyyHyphenMMHyphendd = "yyyy-MM-dd"
    case weekday = "EEEE"
}


enum ViewState {
    case initialise
    case loading
    case loaded
    case failed(msg: String)
}

enum BookingNavigatationType {
    case createBooking
    case bookingDetails
}

enum FocusFields: Hashable {
    case email
    case password
    case name
    case reTypePassword
}

final class Utility {
    
    static let shared = Utility()
    
    static var appTheme = AppTheme.light
    var userType: AppUserType = .loggedIn
    
    //Supabase DB constants
    
    static let dbProjectURL = "https://zbwgpgokalfecrqsyzvt.supabase.co"
    static let dbAPIKey = "sb_publishable_-EF42kwRbZNQuMDg0DMdxw_J-H5NFh4"
    
    
    private init() {
        
    }
    
    func setUserType(user: AppUserType) {
        userType = user
    }
    
    static func changeAppTheme(theme: AppTheme) {
        appTheme = theme
    }
}

