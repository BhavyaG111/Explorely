//
//  BookingListViewModel.swift
//  Explorely
//
//  Created by Bhavya on 16/12/26.
//

import Foundation

@Observable class BookingListViewModel {
 
    // MARK: - PROPERTIES
    private var repository: BookingRepository
    // Data Model Properties
    var arrBookings: [BookingModel] = [BookingModel]()
    var arrFilteredBookings: [BookingModel] {
        if searchText.isEmpty {
            return arrBookings
        } else {
            return arrBookings.filter { booking in
                (
                    (booking.destination?.name ?? "").contains(searchText) ||
                    (booking.destination?.country ?? "").contains(searchText) ||
                    (booking.bookingReference).contains(searchText) ||
                    (booking.departureDate).contains(searchText) ||
                    (booking.returnDate).contains(searchText)
                )
            }
        }
    }
    // Search Destinations Propeties
    var searchText: String = ""
    var isSearchEnable: Bool = false
    // Loading/Alert Properties
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    
    // MARK: - INIT Function
    init(repository: BookingRepository) {
        self.repository = repository
        getBookingList()
    }
}

// MARK: - CUSTOM FUNCTIONS
extension BookingListViewModel {
    
    func getBookingList() {
        Task {
            await apiGetBookings()
        }
    }

    // UI - Alert : Set Alert Values and display/hide alert
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
}

// MARK: - API FUNCTIONS
extension BookingListViewModel {
    
    private func apiGetBookings() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            let model = try await repository.bookingList()
            self.arrBookings = model
        } catch {
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
}
