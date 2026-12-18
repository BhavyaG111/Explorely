//
//  BookingSummaryView.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import SwiftUI

struct BookingSummaryView: View {
    // MARK: - PROPERTIES
    @Bindable var viewModel: BookingViewModel
    @State var bookingNavigatationType : BookingNavigatationType
    @Environment(HomeNavigtionCoordinator.self) private var coordinator

    // MARK: - INIT Function
    init(viewModel: BookingViewModel, bookingNavigatationType : BookingNavigatationType) {
        self.viewModel = viewModel
        self.bookingNavigatationType = bookingNavigatationType
    }
    
    // MARK: - BODY
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            destinationDetailsView
            tripDetailsView
            Divider()
            priceBreakdownView
            Spacer()
            if bookingNavigatationType == .createBooking {
                buttonContinue
            }
        }
        .padding(.horizontal, AppSpacing.medium)
        .padding(.bottom, AppSpacing.medium)
        .padding(.top, bookingNavigatationType == .bookingDetails ? AppSpacing.medium : 0 )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Utility.appTheme.backgroundColor)
    }
    
    var destinationDetailsView: some View {
        DestinationHorizontalCardView(destination: $viewModel.destination)
    }
    
    var buttonContinue: some View {
        Button("Confirm Booking") {
            viewModel.navigateToNextBookingStep()
        }
        .modifier(RoundedButtonModifier())
    }
    
    
    var tripDetailsView: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            Text("Trip Details")
                .font(AppFonts.title)
            
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: "calendar")
                
                VStack(alignment: .leading, spacing: 0) {
                    Text(viewModel.bookingModel.displayTripDatesDuration)
                    
                    Text("(\(viewModel.bookingModel.displayTripDays))")
                }
            }
            
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: "person.fill")
                let travellers = viewModel.bookingModel.travellers > 1 ? "Travellers" : "Traveller"
                Text("\(viewModel.bookingModel.travellers) \(travellers)")
            }
        }
        .foregroundStyle(Utility.appTheme.textPrimaryColor)
    }
    
    var priceBreakdownView: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            Text("Price Breakdown")
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
                .font(AppFonts.title)
            subTotalPriceView
            taxFeeView
            totalPriceView
        }
    }
    
    var subTotalPriceView: some View {
        HStack(alignment: .center) {
            Text("\(Text(viewModel.destination.perPersonPrice, format: .currency(code: "USD").precision(.fractionLength(0...2)))) X \(Text("\(viewModel.bookingModel.travellers) Person"))")
            Spacer(minLength: AppSpacing.xSmall)
            Text(viewModel.bookingModel.subtotal, format: .currency(code: "USD").precision(.fractionLength(0...2)))
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
        }
        .foregroundStyle(Utility.appTheme.textSecondayColor)
        .font(AppFonts.heading)
    }
    
    var taxFeeView: some View {
        HStack(alignment: .center) {
            Text("Taxes & Fees")
            Spacer(minLength: AppSpacing.xSmall)
           
            Text(viewModel.bookingModel.taxesFees, format: .currency(code: "USD").precision(.fractionLength(0...2)))
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
        }
        .foregroundStyle(Utility.appTheme.textSecondayColor)
        .font(AppFonts.heading)
    }
    
    var totalPriceView: some View {
        HStack(spacing: AppSpacing.xxSmall) {
            Text("Total Amount")
            
            Spacer()
            Text(viewModel.bookingModel.totalPrice, format: .currency(code: "USD").precision(.fractionLength(0...2)))
            
            Text("USD")
                .font(AppFonts.body)
        }
        .font(AppFonts.title)
        .foregroundStyle(Utility.appTheme.textPrimaryColor)
        .frame(maxWidth: .infinity)
        .padding(AppSpacing.medium)
        .background(Utility.appTheme.accentColor.opacity(0.3))
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.buttonCornerRadius))
    }
    
    var backButton: some View {
        Button {
            coordinator.popVC()
        } label: {
            Image(systemName: "arrow.backward")
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension BookingSummaryView {
    
}

#Preview {
    BookingSummaryView(viewModel: BookingViewModel(repository: BookingRepository(), destination: DestinationModel.sampleDestination), bookingNavigatationType: .createBooking)
        .environment(HomeNavigtionCoordinator())
}
