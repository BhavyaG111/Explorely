//
//  NotificationsViewModel.swift
//  Explorely
//
//  Created by Bhavya on 05/12/26.
//

import Foundation

@Observable class NotificationsViewModel {
 
    // MARK: - PROPERTIES
    // Data Model Properties
    var arrNotifications: [String] = []
    // Loading/Alert Properties
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    
    // MARK: - INIT Function
    init() {
        getNotifications()
    }
}

// MARK: - CUSTOM FUNCTIONS
extension NotificationsViewModel {
    
    func getNotifications() {
        apiGetNotifications()
    }

    // UI - Alert : Set Alert Values and display/hide alert
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
}

// MARK: - API FUNCTIONS
extension NotificationsViewModel {
    
    private func apiGetNotifications() {
        isLoading = true
        defer {
            isLoading = false
        }
        self.arrNotifications = ["", "", "", "", "", ""]
    }
}
