//
//  PreLoginNavCoordinatorView.swift
//  Explorely
//
//  Created by Bhavya on 03/12/26.
//

import SwiftUI

struct PreLoginNavCoordinatorView: View {
    
    @State private var navCoordinator = PreLoginNavCoordinator()
    
    var body: some View {
            
        NavigationStack(path: $navCoordinator.path) {
            WelcomeView(viewModel: WelcomeViewModel(repository: DestinationRepository()))
                .navigationDestination(for: PreLoginRoute.self) { route in
                    switch route {
                    case .login:
                        LoginView(viewModel: LoginViewModel(repository: AuthRepository()))
                    case .forgetPassword:
                        ForgetPasswordView(viewModel: ForgetPasswordViewModel(repository: AuthRepository()))
                    case .signup:
                        SignupView(viewModel: SignupViewModel(repository: AuthRepository()))
                    }
                    
                }
        }
        .toolbarColorScheme(Utility.appTheme == .dark ? .dark : .light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .environment(navCoordinator)
    }
}
