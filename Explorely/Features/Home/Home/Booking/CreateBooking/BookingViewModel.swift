//
//  BookingViewModel.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import Foundation

@MainActor
@Observable class BookingViewModel {
    
    // MARK: - PROPERTIES
    private(set) var repository: BookingRepository
    // Loading/Alert Properties
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    // Booking Steps Properties
    var currentBookingStep: BookingStep = BookingStep.booking
    let totalBookingSteps = BookingStep.allCases.count
    // Data Model Properties
    var bookingModel: BookingModel = BookingModel()
    var destination: DestinationModel
    var taxPercentage: Double = 5
    var feePercentage: Double = 5
    // View Presentation Properties
    var isNavigateToHome: Bool = false
    var isCalendarPresented: Bool = false
    
    // MARK: - INIT Function
    init(repository: BookingRepository, destination: DestinationModel) {
        self.repository = repository
        self.destination = destination
        self.bookingModel.destinationId = destination.id
    }
    
    init(repository: BookingRepository, destination: DestinationModel, bookingModel: BookingModel) {
        self.repository = repository
        self.destination = destination
        self.bookingModel = bookingModel
        self.bookingModel.destinationId = destination.id
    }
}

// MARK: - CUSTOM FUNCTIONS
extension BookingViewModel {
    
    func goBackToPreviousBookingStep() {
        if currentBookingStep == .booking {
            setupAlertValues(show: true, msg: "Are you sure you want to quit booking and go back? You booking data will be lost.", type: .permission)
        } else {
            currentBookingStep = BookingStep(rawValue: currentBookingStep.value - 1) ?? .booking
        }
    }
    
    func navigateToNextBookingStep() {
        switch currentBookingStep {
        case .booking:
            validateAndSaveBookingData()
        case .travellerDetails:
            validateAndSaveTravellerDetails()
        case .summary:
            createBooking()
        case .confirmation:
            isNavigateToHome = true
        }
    }
    
    func validateAndSaveBookingData()  {
        do {
            try isValidDatesAndTravellerCount()
            currentBookingStep = .travellerDetails
        } catch {
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
    
    func isValidDatesAndTravellerCount() throws  {
        guard bookingModel.travellers > 0 else {
            throw ValidationError.invalidTravellerCount
        }
        guard bookingModel.departureDate.toDate(format: .yyyyHyphenMMHyphendd) >= Date().toDateString(with: .yyyyHyphenMMHyphendd).toDate(format: .yyyyHyphenMMHyphendd) else {
            throw ValidationError.invalidStartDate
        }
        guard bookingModel.returnDate > bookingModel.departureDate else {
            throw ValidationError.invalidEndDate
        }
    }
    
    func validateAndSaveTravellerDetails()  {
        do {
            try isValidTravellerDetails()
            let subTotal = Double(bookingModel.travellers) * (destination.perPersonPrice)
            let tax = (subTotal * taxPercentage) / 100
            let fee = (subTotal * feePercentage) / 100
            let totalPrice = subTotal + tax + fee
            bookingModel.pricePerPerson = destination.perPersonPrice
            bookingModel.taxesFees = tax + fee
            bookingModel.subtotal = subTotal
            bookingModel.totalPrice = totalPrice
            currentBookingStep = .summary
        } catch {
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
    
    func isValidTravellerDetails() throws  {
        guard !bookingModel.fullName.isEmpty else {
            throw ValidationError.emptyField(fieldName: "Name")
        }
        guard bookingModel.email.isEmailValid else {
            throw ValidationError.invalid(fieldName: "Email address")
        }
        guard !(bookingModel.phone).isEmpty else {
            throw ValidationError.emptyField(fieldName: "Phone number")
        }
    }
    
    func createBooking() {
        Task {
           await apiCreateBooking()
        }
    }
    
    // UI - Alert : Set Alert Values and display/hide alert
    func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
}

// MARK: - API FUNCTIONS
extension BookingViewModel {
    
    private func apiCreateBooking() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            let model = try await repository.createBooking(bookingModel: bookingModel)
            self.bookingModel.bookingReference = model.bookingReference
            currentBookingStep = .confirmation
        } catch {
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
}
