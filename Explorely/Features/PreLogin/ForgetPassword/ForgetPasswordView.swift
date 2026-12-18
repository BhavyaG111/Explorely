//
//  ForgetPasswordView.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//

import SwiftUI

struct ForgetPasswordView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: ForgetPasswordViewModel
    @Environment(PreLoginNavCoordinator.self) private var navCoordinator
    
    // MARK: - INIT Function
    init(viewModel: ForgetPasswordViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        viewForgetPassword
            .padding(AppSpacing.medium)
            .background(Utility.appTheme.backgroundColor)
            .navigationTitle("Forget Password")
            .navigationBarTitleDisplayMode(.large)
            .alert("", isPresented: $viewModel.isAlertPresented) {
                Button("Ok") {
                }
            } message: {
                Text(viewModel.alertInfo.msg)
            }
            .preferredColorScheme(Utility.appTheme == .dark ? .dark : .light)
    }
    
    var viewForgetPassword: some View {
        VStack(alignment: .leading, spacing: AppSpacing.large) {
            textFieldEmail
            Spacer().frame(height: AppSpacing.xSmall)
            buttonSubmit
            Spacer()
        }
        .overlay {
            if viewModel.isLoading {
                CustomProgressView()
            }
        }
    }
    
    
    var textFieldEmail: some View {
        TextField(text: $viewModel.textEmail) {
            Text("Email")
                .foregroundStyle(Utility.appTheme.placeholderColor)
        }
        .keyboardType(.emailAddress)
        .modifier(TextFieldModifier())
        .textContentType(.emailAddress)
    }
    
    var buttonSubmit: some View {
        Button("Submit") {
            viewModel.forgetPassword()
        }
        .modifier(RoundedButtonModifier())
        .disabled(viewModel.isLoading)
    }
}

// MARK: - CUSTOM FUNCTIONS
extension ForgetPasswordView {
    
}

#Preview {
    ForgetPasswordView(viewModel: ForgetPasswordViewModel(repository: AuthRepository()))
        .environment(PreLoginNavCoordinator())
}
