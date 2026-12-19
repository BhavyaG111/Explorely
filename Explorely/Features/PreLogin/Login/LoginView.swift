//
//  LoginView.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//

import SwiftUI

struct LoginView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: LoginViewModel
    @AppStorage("Explorely_email") var email: String = ""
    @Environment(PreLoginNavCoordinator.self) private var navCoordinator
    @Environment(AppRouter.self) private var appRouter
    @FocusState private var focusField: FocusFields?

    // MARK: - INIT Function
    init(viewModel: LoginViewModel) {
        self.viewModel = viewModel
        viewModel.textEmail = email
        viewModel.fetchSavedPasswordFromKeychain()
    }
    
    // MARK: - BODY
    var body: some View {
        loginViewContainer
            .padding(AppSpacing.medium)
            .background(Utility.appTheme.backgroundColor)
            .navigationTitle("Login")
            .navigationBarBackButtonHidden()
            .navigationBarTitleDisplayMode(.large)
            .alert("", isPresented: $viewModel.isAlertPresented) {
                Button("Ok") {
                    
                }
            } message: {
                Text(viewModel.alertInfo.msg)
            }
            .preferredColorScheme(Utility.appTheme == .dark ? .dark : .light)
            .onChange(of: viewModel.isNavigateToHome) { oldValue, newValue in
                if newValue {
                    appRouter.showHome()
                }
            }
    }
    
    var loginViewContainer: some View {
        VStack(alignment: .leading, spacing: AppSpacing.large) {
            textFieldEmail
            textFieldPassword
            viewRememberMeContainer
            Spacer().frame(height: AppSpacing.xSmall)
            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                buttonSubmit
                buttonSignup
            }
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
        .focused($focusField, equals: .email)
        .submitLabel(.next)
        .onSubmit {
            focusField = .password
        }
    }
    
    var textFieldPassword: some View {
        PasswordTextField(title: "", placeholder: "Password", text: $viewModel.textPassword, isSecure: true, isPasswordVisible: viewModel.isPasswordVisible) {
            viewModel.isPasswordVisible.toggle()
        }
        .keyboardType(.default)
        .textContentType(.password)
        .focused($focusField, equals: .password)
        .submitLabel(.done)
        .onSubmit {
            focusField = nil
        }
    }
    
    var buttonSubmit: some View {
        Button("Submit") {
            viewModel.login()
        }
        .modifier(RoundedButtonModifier())
        .disabled(viewModel.isLoading)
    }
    
    var viewRememberMeContainer: some View {
        HStack(alignment: .center) {
            buttonRememberMe
            Spacer()
            buttonForgetPassword
        }
        .foregroundStyle(Utility.appTheme.accentColor)
    }
    
    var buttonRememberMe: some View {
        Button(role: .confirm) {
            rememberEmailPassword()
        } label: {
            HStack {
                Image(systemName: viewModel.isRememberMeActive ? "checkmark.square.fill": "square")
                Text("Remember me")
            }
            .font(AppFonts.body)
            .foregroundStyle(Utility.appTheme.accentColor)
        }
    }
    
    var buttonForgetPassword: some View {
        Button("Forget Password?") {
            viewModel.isNavigateToForgetPassword = true
            navigateToForgetPassword()
        }
        .font(AppFonts.caption)
    }
    
    var buttonSignup: some View {
        HStack {
            Button(action: {
                viewModel.isNavigateToSignup = true
                navigateToSignup()
            }, label: {
                Text("\(Text("Do not have an account?").foregroundStyle(Utility.appTheme.textPrimaryColor)) \(Text("Sign up").bold().foregroundStyle(Utility.appTheme.accentColor)) ")
            })
            .font(AppFonts.caption)
        }
        .frame(maxWidth: .infinity)
    }
}


// MARK: - CUSTOM FUNCTIONS
extension LoginView {
    
    private func rememberEmailPassword() {
        viewModel.isRememberMeActive.toggle()
        if viewModel.isRememberMeActive {
            email = viewModel.textEmail
            viewModel.savePasswordToKeyChain(password: viewModel.textPassword)
        } else {
            email = ""
            viewModel.savePasswordToKeyChain(password: "")
        }
    }
    
    private func navigateToForgetPassword() {
        navCoordinator.pushVC(.forgetPassword)
    }
    
    private func navigateToSignup() {
        navCoordinator.pushVC(.signup)
    }
}

#Preview {
    LoginView(viewModel: LoginViewModel(repository: AuthRepository()))
        .environment(PreLoginNavCoordinator())
        .environment(AppRouter())
}
