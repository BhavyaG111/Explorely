//
//  ForgetPasswordViewModel.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//

import Foundation

@Observable class ForgetPasswordViewModel {
 
    // MARK: - PROPERTIES
    private(set) var repository: AuthRepository
    var textEmail: String = ""
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    
    // MARK: - INIT Function
    init(repository: AuthRepository) {
        self.repository = repository
    }
}

// MARK: - CUSTOM FUNCTIONS
extension ForgetPasswordViewModel {
    
    func forgetPassword() {
        let isValid = validateEmail()
        switch isValid {
        case .success:
            setupAlertValues(show: false, msg: "", type: .info)
            Task {
                await apiForgetPassword()
            }
        case .error(let msg):
            setupAlertValues(show: true, msg: msg, type: .error)
        }
    }
    
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
   
    private func validateEmail() -> Result {
        textEmail = textEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        if textEmail.isEmpty {
            return .error(msg: "Please enter Email address.")
        } else if !textEmail.isEmailValid {
            return .error(msg: "Please enter a valid email address.")
        }
        return .success
    }
}

// MARK: - API FUNCTIONS
extension ForgetPasswordViewModel {
    
    private func apiForgetPassword() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            try await repository.forgotPassword(email: textEmail)
            setupAlertValues(show: true, msg: "Reset password link has been sent to you registered email address.\nPlease check.", type: .success)
        } catch {
            print("Error:", error.localizedDescription.debugDescription)
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
}
