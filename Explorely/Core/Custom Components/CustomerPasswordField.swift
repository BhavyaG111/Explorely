//
//  CustomerPasswordField.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//


import SwiftUI

struct PasswordTextField: View {
    
    let title: String
    let titleColor: Color = Utility.appTheme.textPrimaryColor
    let placeholder: String
    let placeHolderColor: Color = Utility.appTheme.placeholderColor
    let font = AppFonts.heading
    @Binding var text: String
    
    var isSecure: Bool = false
    var isPasswordVisible: Bool = false
    var togglePasswordVisibility: (() -> Void)?
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            if !title.isEmpty {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(titleColor)
            }
            HStack {
                
                Group {
                    if isSecure && !isPasswordVisible {
                        SecureField(text: $text) {
                            Text("\(placeholder)")
                                .foregroundStyle(placeHolderColor)
                        }
                    } else {
                        TextField(text: $text) {
                            Text("\(placeholder)")
                                .foregroundStyle(placeHolderColor)
                        }
                    }
                }
                .textInputAutocapitalization(
                    isSecure ? .never : .never
                )
                .autocorrectionDisabled()
                .keyboardType(
                    isSecure ? .default : .emailAddress
                )
                
                if isSecure {
                    Button {
                        togglePasswordVisibility?()
                    } label: {
                        Image(
                            systemName: isPasswordVisible
                            ? "eye.slash"
                            : "eye"
                        )
                        .foregroundStyle(.secondary)
                    }
                }
            }
            .modifier(TextFieldModifier())
        }
    }
}
