//
//  TravellerDetailsView.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import SwiftUI

struct TravellerDetailsView: View {
    // MARK: - PROPERTIES
    @Bindable var viewModel: BookingViewModel
    
    // MARK: - INIT Function
    init(viewModel: BookingViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            headerView
            VStack(alignment: .leading, spacing: AppSpacing.large) {
                textFieldName
                textFieldEmail
                textFieldPhone
                textFieldSpecialRequest
            }
            .foregroundStyle(Utility.appTheme.textPrimaryColor)
            Spacer()
            buttonContinue
        }
        .padding(.horizontal, AppSpacing.medium)
        .padding(.bottom, AppSpacing.medium)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Utility.appTheme.backgroundColor)
    }
    
    var headerView: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            Text("Traveller Details")
                .font(AppFonts.title)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
            
            Text("Please provide the contact details for the booking.")
                .font(AppFonts.body)
                .foregroundStyle(Utility.appTheme.textSecondayColor)
            
        }
    }
    
    var textFieldName: some View {
        TextField(text: $viewModel.bookingModel.fullName) {
            Text("Full Name")
        }
        .keyboardType(.alphabet)
        .modifier(TextFieldModifier())
        .textContentType(.name)
    }
    
    var textFieldEmail: some View {
        TextField(text: $viewModel.bookingModel.email) {
            Text("Email Address")
        }
        .keyboardType(.emailAddress)
        .modifier(TextFieldModifier())
        .textContentType(.emailAddress)
    }
    
    var textFieldPhone: some View {
        TextField(text: $viewModel.bookingModel.phone) {
            Text("Phone Number")
        }
        .keyboardType(.phonePad)
        .modifier(TextFieldModifier())
        .textContentType(.telephoneNumber)
    }
    
    var textFieldSpecialRequest: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text("\(Text("Special Requests")) \((Text("(Optional)").foregroundStyle(Utility.appTheme.textSecondayColor)))")
                .font(AppFonts.heading)
            
            TextField("e.g. window seat, dietary needs...", text: $viewModel.bookingModel.specialRequests, axis: .vertical)
                .keyboardType(.default)
                .modifier(TextFieldModifier())
        }
    }
    
    var buttonContinue: some View {
        Button("Continue to Summary") {
            viewModel.navigateToNextBookingStep()
        }
        .modifier(RoundedButtonModifier())
    }
}

// MARK: - CUSTOM FUNCTIONS
extension TravellerDetailsView {
    
}

#Preview {
    TravellerDetailsView(viewModel: BookingViewModel(repository: BookingRepository(), destination: DestinationModel.sampleDestination))
}
