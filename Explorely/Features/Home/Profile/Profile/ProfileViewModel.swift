//
//  ProfileViewModel.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import Foundation

@MainActor
@Observable class ProfileViewModel {
 
    // MARK: - PROPERTIES
    // Repository Properties
    private(set) var authRepository: AuthRepository
    private(set) var profileRepository: ProfileRepository
    // Data Model Properties
    var userModel: UserModel = UserModel.currentUser
    // Loading/Alert Properties
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    // View State Properties
    var profileImageState: ViewState = .initialise
    // View Presentation Properties
    var isLogoutSuccess: Bool = false
    var isPhotoPickerPresented: Bool = false
    
    // MARK: - INIT Function
    init(authRepository: AuthRepository, profileRepository: ProfileRepository) {
        self.authRepository = authRepository
        self.profileRepository = profileRepository
        Task {
            await fetchUserProfile()
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension ProfileViewModel {
    
    func showLogoutAlert() {
        setupAlertValues(show: true, msg: "Are you sure you ant to Logout?", type: .permission)
    }
    
    func logout() {
        Task {
            await apiLogout()
        }
    }
    
    func uploadProfileImage(image: Data) {
        Task {
            await apiUploadProfileImage(image: image)
        }
    }
    
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
}

// MARK: - API FUNCTIONS
extension ProfileViewModel {
    
    func fetchUserProfile() async {
        await performAPICall {
            try await profileRepository.fetchUserProfile()
        } onSuccess: { model in
            self.userModel = model
        }
    }
    
    private func apiLogout() async {
        await performAPICall {
            try await authRepository.logout()
        } onSuccess: { _ in
            self.isLogoutSuccess = true
        }
    }
    
    /// API Perform Function
    @MainActor
    func performAPICall<T>(request: () async throws -> T, onSuccess : ((T) -> Void)? = nil) async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            let result = try await request()
            onSuccess?(result)
        } catch {
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
    
    
    private func apiUploadProfileImage(image: Data) async {
        profileImageState = .loading
        do {
            let profileImage = try await profileRepository.uploadProfilePhoto(imageData: image)
            userModel.profilePic = profileImage
            UserModel.currentUser.profilePic = profileImage
            profileImageState = .loaded
        } catch {
            profileImageState = .failed(msg: error.localizedDescription)
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
}
