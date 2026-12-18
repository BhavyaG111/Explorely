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
    
    var accentColor: Color {
        switch self {
//        case .dark : return AppColors.backgroundPrimary
        default: return AppColors.accent
        }
    }
    
    var backgroundColor: Color {
        switch self {
//        case .dark : return AppColors.backgroundPrimary
        default: return AppColors.backgroundPrimary
        }
    }
    
    var backgroundSecondaryColor: Color {
        switch self {
//        case .dark : return AppColors.backgroundPrimary
        default: return AppColors.backgroundSecondary
        }
    }
    
    var placeholderColor: Color {
        switch self {
//        case .dark : return AppColors.backgroundPrimary
        default: return AppColors.placeholderLight
        }
    }
    
    var textPrimaryColor: Color {
        switch self {
//        case .dark : return AppColors.textPrimary
        default: return AppColors.textPrimary
        }
    }
    
    var textSecondayColor: Color {
        switch self {
//        case .dark : return AppColors.textHeadline
        default: return AppColors.textSecondary
        }
    }
    
    var textHeadlineColor: Color {
        switch self {
//        case .dark : return AppColors.textHeadline
        default: return AppColors.textHeadline
        }
    }
    
    var lightGrayBackgroundColor: Color {
        switch self {
        case .dark : return AppColors.darkGray
        default: return AppColors.lightGray
        }
    }
    
    var selectionColor: Color {
        switch self {
        case .dark : return AppColors.appWhite
        default: return AppColors.appBlack
        }
    }
    
//    var selectedTextColor: Color {
//        switch self {
//        case .dark : return AppColors.appWhite
//        default: return AppColors.appBlack
//        }
//    }
//    
//    var unSelectedTextColor: Color {
//        switch self {
//        case .dark : return AppColors.appWhite
//        default: return AppColors.appBlack
//        }
//    }
    
    var appBlack: Color {
        return AppColors.appBlack
    }
    
    var appWhite: Color {
        return AppColors.appWhite
    }
    
    var shadowColor: Color {
        return AppColors.appBlack.opacity(0.5)
    }
}

fileprivate enum AppColors {
    
    static let accent = Color("AccentColor")
    
    static let backgroundPrimary = Color("background")
    static let backgroundSecondary = Color("backgroundSecondary")

    static let placeholderLight = Color("placeholder")
    static let textPrimary = Color("primaryText")
    static let textSecondary = Color("appBlack").opacity(0.6)
    
    static let textHeadline = Color("appWhite")
    
    static let lightGray = Color("appLightGray")
    static let darkGray = Color.gray

    static let appBlack = Color("appBlack")
    static let appWhite = Color("appWhite")

}
