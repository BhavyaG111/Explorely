//
//  BookingConfirmationView.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import SwiftUI

struct BookingConfirmationView: View {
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
            bookingReferenceView
            bookingDetailsView
            Spacer()
            buttonContinue
        }
        .foregroundStyle(Utility.appTheme.textPrimaryColor)
        .padding(.horizontal, AppSpacing.medium)
        .padding(.bottom, AppSpacing.medium)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Utility.appTheme.backgroundColor)
        .onAppear {
            NotificationManager.shared.triggerLocalNotification(text: "Booking has been confimed.")
        }
    }
    
    var buttonContinue: some View {
        Button("Done") {
            viewModel.navigateToNextBookingStep()
        }
        .modifier(RoundedButtonModifier())
    }
    
    var headerImageView: some View {
        Image(systemName: "checkmark.circle.fill")
            .resizable()
            .foregroundStyle(.green)
            .frame(width: 100, height: 100)
            .shadow(radius: 2)
    }
    
    var headerView: some View {
        VStack(alignment: .center, spacing: AppSpacing.medium) {
            headerImageView
            Text("Booking Confirmed!")
                .font(AppFonts.largeTitle)
            
            Text("Your adventure in \(viewModel.destination.name) is all set.")
                .font(AppFonts.body)
        }
        .foregroundStyle(Utility.appTheme.textPrimaryColor)
        .frame(maxWidth: .infinity)
    }
    
    var bookingReferenceView: some View {
        VStack(alignment: .center, spacing: AppSpacing.small) {
            Text("Booking Reference")
                .font(AppFonts.body)
            
            HStack(alignment: .firstTextBaseline) {
                Text("\(viewModel.bookingModel.bookingReference)")
                    .font(AppFonts.title)
                Button {
                    UIPasteboard.general.string = viewModel.bookingModel.bookingReference
                } label: {
                    Image(systemName: "document.on.document")
                        .bold()
                        .foregroundStyle(Utility.appTheme.accentColor)
                }
            }
        }
        .padding(AppSpacing.large)
        .frame(maxWidth: .infinity)
        .background(Utility.appTheme.accentColor.opacity(0.3))
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.buttonCornerRadius))
    }
    
    var bookingDetailsView: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: "calendar")
                
                VStack(alignment: .leading, spacing: 0) {
                    Text(viewModel.bookingModel.displayTripDatesDuration)
                    
                    Text("(\(viewModel.bookingModel.displayTripDays))")
                }
                Spacer()
            }
            
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: "person.fill")
                let travellers = viewModel.bookingModel.travellers > 1 ? "Travellers" : "Traveller"
                Text("\(viewModel.bookingModel.travellers) \(travellers)")

            }
            
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: "envelope")
                Text("Confirmation sent to \(viewModel.bookingModel.email).")

            }
        }
        .padding(AppSpacing.large)
        .frame(maxWidth: .infinity)
        .background(Utility.appTheme.accentColor.opacity(0.3))
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.buttonCornerRadius))
    }
}

// MARK: - CUSTOM FUNCTIONS
extension BookingConfirmationView {

}

#Preview {
    BookingConfirmationView(viewModel: BookingViewModel(repository: BookingRepository(), destination: DestinationModel.sampleDestination))
}
