//
//  LoginViewModel.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//



import Foundation
import SwiftUI

@Observable class LoginViewModel {
 
    // MARK: - PROPERTIES
    let passwordKeyName = "Explorely_password"
    private(set) var repository: AuthRepository
    var textEmail: String = ""
    var textPassword: String = ""
    var isRememberMeActive: Bool = false
    var isNavigateToForgetPassword: Bool = false
    var isNavigateToSignup: Bool = false
    var isPasswordVisible: Bool = false
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    var isNavigateToHome: Bool = false

    // MARK: - INIT Function
    init(repository: AuthRepository) {
        self.repository = repository
    }
}

// MARK: - CUSTOM FUNCTIONS
extension LoginViewModel {
    
    // MARK:- Fetch Saved Password
    func fetchSavedPasswordFromKeychain() {
        if let passwordData = KeyChainHelper.fetch(key: passwordKeyName), let password = String(data: passwordData, encoding: .utf8), !password.isEmpty {
            textPassword = password
            isRememberMeActive = !textEmail.isEmpty && !textPassword.isEmpty
        }
    }
    
    // MARK:- Remember Password
    func savePasswordToKeyChain(password: String) {
        let password = password.trimmingCharacters(in: .whitespacesAndNewlines)
        if let passwordData = password.data(using: .utf8) {
            KeyChainHelper.store(passwordData, key: passwordKeyName)
        }
    }
    
    func login() {
        let isValid = validateInput()
        switch isValid {
        case .success:
            setupAlertValues(show: false, msg: "", type: .info)
            Task {
                await apiLogin()
            }
        case .error(let msg):
            setupAlertValues(show: true, msg: msg, type: .error)
        }
    }
    
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
    
    private func validateInput() -> Result {
        let email = textEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        let password = textPassword.trimmingCharacters(in: .whitespacesAndNewlines)
        if email.isEmpty {
            return .error(msg: "Please enter Email address.")
        } else if !email.isEmailValid {
            return .error(msg: "Please enter a valid email address.")
        } else if password.isEmpty {
            return .error(msg: "Please enter your password.")
        } else if password.count <= 6 {
            return .error(msg: "Password length should be greater than 6.")
        }
        return .success
    }  
}

// MARK: - API FUNCTIONS
extension LoginViewModel {
    
    private func apiLogin() async {
        isLoading = true
        if isRememberMeActive {
            
        }
        defer {
            isLoading = false
        }
        do {
            let email = textEmail.trimmingCharacters(in: .whitespacesAndNewlines)
            let password = textPassword.trimmingCharacters(in: .whitespacesAndNewlines)
            let userModel = try await repository.login(email: email, password: password)
            Utility.shared.setUserType(user: .loggedIn)
            UserModel.currentUser = userModel
//            isNavigateToHome = true
        } catch {
            print("Error:", error.localizedDescription.debugDescription)
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
}
