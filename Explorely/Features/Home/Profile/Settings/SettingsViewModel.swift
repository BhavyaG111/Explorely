//
//  SettingsViewModel.swift
//  Explorely
//
//  Created by Bhavya on 05/12/26.
//

import Foundation

@Observable class SettingViewModel {
    
    // MARK: - PROPERTIES
    var isDarkMode: Bool = false
    
    // MARK: - INIT Function
    init() {
        isDarkMode = Utility.appTheme == .dark
    }
}

// MARK: - CUSTOM FUNCTIONS
extension SettingViewModel {
    
    

}

// MARK: - API FUNCTIONS
extension SettingViewModel {
    
    private func apiLogin() {
        
    }
}
