//
//  BookingView.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import SwiftUI

struct BookingView: View {
    
    // MARK: - PROPERTIES
    @State private var viewModel: BookingViewModel
    @Environment(HomeNavigtionCoordinator.self) private var coordinator
    
    // MARK: - INIT Function
    init(viewModel: BookingViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        bookingTabView
            .navigationTitle("Book Your Trip")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden()
            .toolbar {
                if viewModel.currentBookingStep != .confirmation {
                    ToolbarItem(placement: .topBarLeading) {
                        backButton
                    }
                }
            }
            .alert("", isPresented: $viewModel.isAlertPresented) {
                switch viewModel.alertInfo.type {
                case .permission:
                    Button("Go Back", role: .destructive) {
                        coordinator.popVC()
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
            .onChange(of: viewModel.isNavigateToHome) { oldValue, newValue in
                if newValue {
                    coordinator.popToRoot()
                }
            }
            .sheet(isPresented: $viewModel.isCalendarPresented) {
                CalendarView(selectedStartDate: viewModel.bookingModel.departureDate.toDate(format: .yyyyHyphenMMHyphendd), selectedEndDate: viewModel.bookingModel.returnDate.toDate(format: .yyyyHyphenMMHyphendd), isMultiSelectionOn: true) { dates in
                    viewModel.bookingModel.departureDate = dates.first?.toDateString(with: .yyyyHyphenMMHyphendd) ?? Date().toDateString(with: .yyyyHyphenMMHyphendd)
                    viewModel.bookingModel.returnDate = dates.last?.toDateString(with: .yyyyHyphenMMHyphendd) ?? Date().toDateString(with: .yyyyHyphenMMHyphendd)
                }
            }
    }
    
    var backButton: some View {
        Button {
            viewModel.goBackToPreviousBookingStep()
        } label: {
            Image(systemName: "arrow.backward")
        }
    }
    
    var bookingTabView: some View {
        VStack {
            switch viewModel.currentBookingStep {
            case .booking:
                bookingDatesAndTravellers
            case .travellerDetails:
                TravellerDetailsView(viewModel: viewModel)
            case .summary:
                BookingSummaryView(viewModel: viewModel, bookingNavigatationType: .createBooking)
            case .confirmation:
                BookingConfirmationView(viewModel: viewModel)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    var bookingDatesAndTravellers: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium) {
            imageDestination
            viewDestinationDetails
            selectTravelDatesView
            travellerCountView
            Spacer()
            buttonBooking
        }
        .padding(.horizontal, AppSpacing.medium)
        .padding(.bottom, AppSpacing.medium)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Utility.appTheme.backgroundColor)
    }
    
    var imageDestination: some View {
        Group {
            ImageWithOverlayView(imageURL: viewModel.destination.imageURL, gardientColors: [])
        }
        .containerRelativeFrame(.vertical) { length, _ in
            length * 0.3
        }
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
    }
    
    var viewDestinationDetails: some View {
        HStack {
            Text(viewModel.destination.name)
                .font(AppFonts.title)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
            Spacer()
            ratingView
        }
    }
    
    var ratingView: some View {
        HStack(spacing: AppSpacing.xxSmall) {
            Image(systemName: "star.fill")
                .foregroundStyle(.yellow)
            Text((viewModel.destination.ratings ?? 0), format: .number.precision(.fractionLength(0...1)))
                .font(AppFonts.body)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
        }
        .bold()
    }
    
    var selectTravelDatesView: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text("Select Travel Dates")
                .font(AppFonts.title)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
            
            HStack {
                let checkInDate = viewModel.bookingModel.departureDate
                let checkInDay = viewModel.bookingModel.departureDate.toDate(format: .yyyyHyphenMMHyphendd).toDateString(with: .weekday)
                let checkOutDate = viewModel.bookingModel.returnDate
                let checkOutDay = viewModel.bookingModel.returnDate.toDate(format: .yyyyHyphenMMHyphendd).toDateString(with: .weekday)

                TitleValueDescriptionView(imageName: "calendar", title: "Check-in", value: "\(checkInDate)", description: "\(checkInDay)")
                
                TitleValueDescriptionView(imageName: "calendar", title: "Check-out", value: "\(checkOutDate)", description: "\(checkOutDay)")
            }
        }
        .onTapGesture {
            openCalendarView()
        }
    }
    
    
    var travellerCountView: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text("Travellers")
                .font(AppFonts.title)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
            
            HStack(alignment: .center, spacing: AppSpacing.medium) {
                Button {
                    if viewModel.bookingModel.travellers == 1 { return }
                    viewModel.bookingModel.travellers -= 1
                } label: {
                    Image(systemName: "minus")
                }
                .padding()
                .frame(height: 48)
                .background(Utility.appTheme.lightGrayBackgroundColor)
                .clipShape(.circle)
                
                Text("\(viewModel.bookingModel.travellers)")
                
                Button {
                    viewModel.bookingModel.travellers += 1
                } label: {
                    Image(systemName: "plus")
                }
                .padding()
                .frame(height: 48)
                .background(Utility.appTheme.accentColor)
                .foregroundStyle(Utility.appTheme.appWhite)
                .clipShape(.circle)
                
            }
            .foregroundStyle(Utility.appTheme.textPrimaryColor)
            .font(AppFonts.heading)
        }
        
    }
    var buttonBooking: some View {
        Button("Continue") {
            viewModel.navigateToNextBookingStep()
        }
        .modifier(RoundedButtonModifier())
    }
    
    struct TitleValueDescriptionView: View {
        
        var imageName: String
        var title: String
        var value: String
        var description: String
        
        init(imageName: String, title: String, value: String, description: String) {
            self.imageName = imageName
            self.title = title
            self.value = value
            self.description = description
        }
        
        var body: some View {
            VStack(alignment: .leading, spacing: AppSpacing.xxSmall) {
                HStack{
                    Image(systemName: imageName)
                    Text(title)
                }
                
                Text(value)
                    .font(AppFonts.title)
                    .foregroundStyle(Utility.appTheme.textPrimaryColor)
                
                Text(description)
            }
            .font(AppFonts.body)
            .foregroundStyle(Utility.appTheme.textSecondayColor)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, AppSpacing.small)
            .padding(.vertical, AppSpacing.medium)
            .background(Utility.appTheme.accentColor.opacity(0.3))
            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.buttonCornerRadius))
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension BookingView {
    
    // Open calendar
    func openCalendarView() {
        viewModel.isCalendarPresented.toggle()
    }
}

#Preview {
    NavigationStack {
        BookingView(viewModel: BookingViewModel(repository: BookingRepository(), destination: DestinationModel.sampleDestination))
    }
    .environment(HomeNavigtionCoordinator())
}
