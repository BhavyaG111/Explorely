//
//  ProfileView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI
import PhotosUI

struct ProfileView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: ProfileViewModel
    @Environment(HomeNavigtionCoordinator.self) private var coordinator
    @Environment(AppRouter.self) private var appRouter
    @State var pickerItem: PhotosPickerItem?

    // MARK: - INIT Function
    init(viewModel: ProfileViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        profileViewContainer
        .scrollContentBackground(.hidden)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentMargins(.top, 0) // Removes the top gap
        .background(Utility.appTheme.backgroundSecondaryColor)
        .onChange(of: viewModel.isLogoutSuccess, { oldValue, newValue in
            if newValue {
                navigateToLogin()
            }
        })
        .overlay {
            if viewModel.isLoading {
                CustomProgressView()
            }
        }
        .alert("", isPresented: $viewModel.isAlertPresented) {
            switch viewModel.alertInfo.type {
            case .permission:
                Button("Logout", role: .destructive) {
                    viewModel.logout()
                }
                Button("Cancel", role: .cancel) {
                    
                }
            default:
                Button("Ok") { }
            }
        } message: {
            Text(viewModel.alertInfo.msg)
        }
        .preferredColorScheme(Utility.appTheme == .dark ? .dark : .light)
        .photosPicker(isPresented: $viewModel.isPhotoPickerPresented, selection: $pickerItem, matching: .images, preferredItemEncoding: .automatic)
        .onChange(of: pickerItem) {
            if pickerItem != nil {
                uploadProfileImage()
            }
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension ProfileView {
    
    var profileViewContainer: some View {
        List {
            if Utility.shared.userType == .guest {
                viewGuestProfileMenu
                    .listRowBackground(Utility.appTheme.backgroundColor)
                    .listRowSeparatorTint(Utility.appTheme.backgroundSecondaryColor)
            } else {
                viewLoggedInUserProfileMenu
                    .listRowBackground(Utility.appTheme.backgroundColor)
                    .listRowSeparatorTint(Utility.appTheme.backgroundSecondaryColor)
            }
        }
        .listStyle(.insetGrouped)
    }
    
    var viewLoggedInUserProfileMenu: some View {
        Group {
            VStack(alignment: .center) {
                viewImage
                viewName
                viewEmail
            }
            .frame(maxWidth: .infinity)
            Section {
                viewBookings
                viewPayment
                viewSettings
            }
            Section {
                viewTerms
                contactUs
                viewLogout
            }
            
        }
    }
    
    var viewGuestProfileMenu: some View {
        Group {
            VStack(alignment: .center) {
                viewImage
                viewName
            }
            .frame(maxWidth: .infinity)
            Section {
                viewTerms
                contactUs
                viewLogin
            }
        }
    }
    
    var viewImage: some View {
        Group {
            ZStack(alignment: .bottomTrailing) {
                switch viewModel.profileImageState {
                case .loading :
                    placeholderImage
                        .overlay {
                            ProgressView()
                                .frame(width: 150, height: 150)
                        }
                default :
                    imageProfileView
                }
                    
                if Utility.shared.userType != .guest {
                    viewEditProfile
                }
            }
        }
        .shadow(radius: 4)
    }
    
    var imageProfileView: some View {
        Group {
            ImageWithOverlayView(imageURL: viewModel.userModel.profilePic, placeholderImage: "person", gardientColors: [])
                .frame(width: 150, height: 150)
                .clipShape(.circle)
        }
    }
    
    var placeholderImage: some View {
        Image(systemName: "person")
            .font(AppFonts.ExtraLargeTitle)
            .frame(width: 150, height: 150)
            .background(Utility.appTheme.accentColor.opacity(0.7))
            .clipShape(.circle)
    }
    
    var viewName: some View {
        Text(viewModel.userModel.name)
            .font(AppFonts.largeTitle)
            .foregroundStyle(Utility.appTheme.textPrimaryColor)
            .background(.clear)
    }
    
    var viewEmail: some View {
        Text(viewModel.userModel.email)
            .font(AppFonts.heading)
            .foregroundStyle(Utility.appTheme.textSecondayColor)
            .background(.clear)
    }
    
    var viewEditProfile: some View {
        Button {
            pickerItem = nil
            viewModel.isPhotoPickerPresented.toggle()
        } label: {
            Image(systemName: "pencil")
        }
        .padding(AppSpacing.buttonCornerRadius)
        .background(Utility.appTheme.appWhite)
        .clipShape(.circle)
        
    }
    
    var viewLogout: some View {
        Button("Logout", systemImage: "questionmark.square") {
            viewModel.showLogoutAlert()
        }
    }
    
    var viewSettings: some View {
        Button("Settings", systemImage: "gear") {
            coordinator.pushVC(.settings)
        }
    }
    
    var viewTerms: some View {
        Button("Terms & Policy", systemImage: "polishzlotysign.square") {
            coordinator.pushVC(.terms(type: .terms))
        }
    }
    
    var contactUs: some View {
        Button("Contact Us", systemImage: "pencil.and.scribble") {
            coordinator.pushVC(.contactUs)
        }
    }
    
    var viewPayment: some View {
        Button("Payment Methods", systemImage: "creditcard") {
            coordinator.pushVC(.paymentMethod)
        }
    }
    
    var viewLogin: some View {
        Button("Log In", systemImage: "gear") {
            navigateToLogin()
        }
    }
    
    var viewBookings: some View {
        Button("Bookings", systemImage: "calendar") {
            coordinator.pushVC(.bookingList)
        }
    }
    
    var buttonNotifications: some View {
        Button {
            coordinator.pushVC(.notifications)
        } label: {
            Image(systemName: "bell")
                .foregroundStyle(Utility.appTheme.appBlack)
        }
        .buttonStyle(.glassProminent)
        .tint(Utility.appTheme.lightGrayBackgroundColor)
    }
}

// MARK: - CUSTOM FUNCTIONS
extension ProfileView {
    
    // Navigate to Login
    func navigateToLogin() {
        appRouter.showOnboarding()
    }
    
    func uploadProfileImage() {
        Task {
            let imageData = try await pickerItem?.loadTransferable(type: Data.self)
            guard let imgData = imageData else { return }
            viewModel.uploadProfileImage(image: imgData)
        }
    }
}

#Preview {
    ProfileView(viewModel: ProfileViewModel(authRepository: AuthRepository(), profileRepository: ProfileRepository()))
        .environment(HomeNavigtionCoordinator())
        .environment(AppRouter())
}
