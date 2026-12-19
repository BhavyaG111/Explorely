//
//  SignupView.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//

import SwiftUI

struct SignupView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: SignupViewModel
    @Environment(PreLoginNavCoordinator.self) private var navCoordinator
    @Environment(AppRouter.self) private var appRouter
    @FocusState private var focusField: FocusFields?

    // MARK: - INIT Function
    init(viewModel: SignupViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        signupViewContainer
            .padding(AppSpacing.medium)
            .background(Utility.appTheme.backgroundColor)
            .navigationTitle("Sign up")
            .navigationBarTitleDisplayMode(.large)
            .alert("", isPresented: $viewModel.isAlertPresented) {
                Button("Ok") {
                    if viewModel.alertInfo.type == .success {
                        appRouter.showHome()
                    }
                }
            } message: {
                Text(viewModel.alertInfo.msg)
            }
            .preferredColorScheme(Utility.appTheme == .dark ? .dark : .light)
    }
    
    var signupViewContainer: some View {
        VStack(alignment: .leading, spacing: AppSpacing.large) {
            textFieldName
            textFieldEmail
            textFieldPassword
            textFieldRePassword
            buttonCheckTerms
            Spacer().frame(height: AppSpacing.xSmall)
            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                buttonSubmit
                buttonLogin
            }
            Spacer()
        }
        .overlay {
            if viewModel.isLoading {
                CustomProgressView()
            }
        }
    }
    
    var textFieldName: some View {
        TextField(text: $viewModel.textName) {
            Text("Name")
                .foregroundStyle(Utility.appTheme.placeholderColor)
        }
        .keyboardType(.alphabet)
        .modifier(TextFieldModifier())
        .textContentType(.name)
        .focused($focusField, equals: .name)
        .submitLabel(.next)
        .onSubmit {
            focusField = .email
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
        .submitLabel(.next)
        .onSubmit {
            focusField = .reTypePassword
        }
    }
    
    var textFieldRePassword: some View {
        PasswordTextField(title: "", placeholder: "Re-type Password", text: $viewModel.textRePassword, isSecure: true, isPasswordVisible: viewModel.isRePasswordVisible) {
            viewModel.isRePasswordVisible.toggle()
        }
        .keyboardType(.default)
        .textContentType(.password)
        .focused($focusField, equals: .reTypePassword)
        .submitLabel(.done)
        .onSubmit {
            focusField = nil
        }
    }
    
    var buttonCheckTerms: some View {
        Button(role: .confirm) {
            viewModel.isTermsChecked.toggle()
        } label: {
            HStack {
                Image(systemName: viewModel.isTermsChecked ? "checkmark.square.fill": "square")
                Text("I have read and agree to the terms & conditions.")
            }
            .font(AppFonts.body)
            .foregroundStyle(Utility.appTheme.accentColor)
        }
    }
    
    var buttonSubmit: some View {
        Button("Submit") {
            viewModel.signup()
        }
        .modifier(RoundedButtonModifier())
        .disabled(viewModel.isLoading)
    }
    
    var buttonLogin: some View {
        HStack {
            Button(action: {
                navCoordinator.popVC()
            }, label: {
                Text("\(Text("Aleady have an account?").foregroundStyle(Utility.appTheme.textPrimaryColor)) \(Text("Login").bold().foregroundStyle(Utility.appTheme.accentColor)) ")
            })
            .font(AppFonts.caption)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - CUSTOM FUNCTIONS
extension SignupView {
    
}

#Preview {
    SignupView(viewModel: SignupViewModel(repository: AuthRepository()))
        .environment(PreLoginNavCoordinator())
        .environment(AppRouter())
}
