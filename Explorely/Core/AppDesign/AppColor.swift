//
//  Fonr.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import SwiftUI

enum AppTheme {
    case light
    case dark
    
    var storageValue: String {
        switch self {
        case .light: return "1"
        case .dark : return "2"
        }
    }
    
   static func getAppTheme(for value: String) -> AppTheme {
        switch value {
        case "2" : return .dark
        default: return .light
        }
    }
    
    var accentColor: Color {
        return AppColors.accent
    }
    
    var backgroundColor: Color {
        switch self {
        case .dark : return AppColors.backgroundPrimaryDark
        default: return AppColors.backgroundPrimary
        }
    }
    
    var backgroundSecondaryColor: Color {
        switch self {
        case .dark : return AppColors.backgroundSecondaryDark
        default: return AppColors.backgroundSecondary
        }
    }
    
    var placeholderColor: Color {
        switch self {
        case .dark : return AppColors.placeholderDark
        default: return AppColors.placeholderLight
        }
    }
    
    var textPrimaryColor: Color {
        switch self {
        case .dark : return AppColors.textPrimaryDark
        default: return AppColors.textPrimary
        }
    }
    
    var textSecondayColor: Color {
        switch self {
        case .dark : return AppColors.textSecondaryDark
        default: return AppColors.textSecondary
        }
    }
    
    var textHeadlineColor: Color {
        switch self {
        case .dark : return AppColors.appBlack
        default: return AppColors.textHeadline
        }
    }
    
    var lightGrayBackgroundColor: Color {
        switch self {
        case .dark : return AppColors.darkGray
        default: return AppColors.lightGray
        }
    }
    
    var buttonBackgroundPrimary: Color {
        return AppColors.appWhite
    }
    
    var selectionColor: Color {
        switch self {
        case .dark : return AppColors.appWhite
        default: return AppColors.appBlack
        }
    }
    
    var appBlack: Color {
        return AppColors.appBlack
    }
    
    var appWhite: Color {
        return AppColors.appWhite
    }
    
    var shadowColor: Color {
        switch self {
        case .dark : AppColors.appWhite.opacity(0.5)
        default: AppColors.appBlack.opacity(0.5)
        }
    }
}

fileprivate struct AppColors {
    
    static let accent = Color("AccentColor")
    
    static let backgroundPrimary = Color("background")
    static let backgroundSecondary = Color("backgroundSecondary")
    
    static let backgroundPrimaryDark = Color("backgroundDark")
    static let backgroundSecondaryDark = Color("backgroundSecondaryDark")

    static let placeholderLight = Color("placeholder")
    static let placeholderDark = Color("placeholderDark")
    
    static let textPrimary = Color("primaryText")
    static let textSecondary = Color("appBlack").opacity(0.6)
    
    static let textPrimaryDark = Color("primaryTextDark")
    static let textSecondaryDark = Color("appWhite").opacity(0.6)

    static let textHeadline = Color("appWhite")
    
    static let lightGray = Color("appLightGray")
    static let darkGray = Color.gray

    static let appBlack = Color("appBlack")
    static let appWhite = Color("appWhite")

}
