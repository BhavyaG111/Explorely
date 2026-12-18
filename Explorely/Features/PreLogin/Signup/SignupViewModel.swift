//
//  SignupViewModel.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//

import Foundation
@Observable class SignupViewModel {
    
    // MARK: - PROPERTIES
    private(set) var repository: AuthRepository
    
    var textName: String = ""
    var textEmail: String = ""
    var textPassword: String = ""
    var textRePassword: String = ""
    var isPasswordVisible: Bool = false
    var isRePasswordVisible: Bool = false
    var isTermsChecked: Bool = false
    var isAlertPresented: Bool = false
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isLoading: Bool = false
    
    // MARK: - INIT Function
    init(repository: AuthRepository) {
        self.repository = AuthRepository()
    }
}

// MARK: - CUSTOM FUNCTIONS
extension SignupViewModel {
    
    func signup() {
        let isValid = validateInput()
        switch isValid {
        case .success:
            setupAlertValues(show: false, msg: "", type: .info)
            Task {
                await apiSignUp()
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
        let name = textName.trimmingCharacters(in: .whitespacesAndNewlines)
        let email = textEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        let password = textPassword.trimmingCharacters(in: .whitespacesAndNewlines)
        if name.isEmpty {
            return .error(msg: "Please enter name.")
        }else if name.count < 3 {
            return .error(msg: "Please enter a valid name.")
        } else if email.isEmpty {
            return .error(msg: "Please enter Email address.")
        } else if !email.isEmailValid {
            return .error(msg: "Please enter a valid email address.")
        } else if password.isEmpty {
            return .error(msg: "Please enter your password.")
        } else if password.count <= 6 {
            return .error(msg: "Password length should be greater than 6.")
        } else if textRePassword.isEmpty {
            return .error(msg: "Please re-enter your password.")
        } else if textPassword != textRePassword{
            return .error(msg: "Password are not matching.")
        } else if !isTermsChecked {
            return .error(msg: "Please check the terms.")
        }
        return .success
    }
}

// MARK: - API FUNCTIONS
extension SignupViewModel {
    
    private func apiSignUp() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            let userModel = try await repository.signup(name: textName.trimmingCharacters(in: .whitespacesAndNewlines), email: textEmail.trimmingCharacters(in: .whitespacesAndNewlines), password: textRePassword.trimmingCharacters(in: .whitespacesAndNewlines))
            Utility.shared.setUserType(user: .loggedIn)
            UserModel.currentUser = userModel
        } catch {
            print("Error:", error.localizedDescription.debugDescription)
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
}
