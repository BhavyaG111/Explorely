//
//  BookingListView.swift
//  Explorely
//
//  Created by Bhavya on 16/12/26.
//

import SwiftUI

struct BookingListView: View {
    
    // MARK: - PROPERTIES
    @State private var viewModel: BookingListViewModel
    @Environment(HomeNavigtionCoordinator.self) private var coordinator
    
    // MARK: - INIT Function
    init(viewModel: BookingListViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        Group {
            if viewModel.arrBookings.isEmpty {
                userEmptyView
            } else {
                VStack {
                    if viewModel.isSearchEnable {
                        searchFilterView
                    }
                    savedListView
                }
            }
        }
        .background(Utility.appTheme.backgroundSecondaryColor)
        .overlay {
            if viewModel.isLoading {
                CustomProgressView()
            }
        }
    }
    
    var savedListView: some View {
        List(viewModel.arrFilteredBookings) { booking in
            BookingCardView(booking: booking)
                .onTapGesture {
                    if let destination = booking.destination {
                        coordinator.pushVC(.bookingDetails(bookingModel: booking, destination: destination))
                    }
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Utility.appTheme.backgroundSecondaryColor)
        }
        .navigationTitle("Bookings")
        .navigationBarTitleDisplayMode(.inline)
        .listRowSeparator(.hidden)
        .scrollContentBackground(.hidden)
        .listStyle(.plain)
        .toolbar {
            buttonSearch
        }
        .refreshable {
            viewModel.getBookingList()
        }
    }
    
    var searchFilterView: some View {
        SearchView(placeholder: "Search...", searchText: $viewModel.searchText, backgroundColor: Utility.appTheme.backgroundSecondaryColor, isFilterHidden: true) { }
    }
    
    var userEmptyView: some View {
        EmptyContentView(title: "No Bookings Yet!", subTitle: "Your bookings will appear here.", image: "exclamationmark.bubble", isButtonHidden: true)
    }
    
    var buttonSearch: some View {
        Button {
            viewModel.isSearchEnable.toggle()
        } label: {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Utility.appTheme.appBlack)
        }
        .buttonStyle(.glassProminent)
        .tint(Utility.appTheme.lightGrayBackgroundColor)
    }
}

// MARK: - CUSTOM FUNCTIONS
extension BookingListView {
    
}

#Preview {
    NavigationStack {
        BookingListView(viewModel: BookingListViewModel(repository: BookingRepository()))
            .environment(HomeNavigtionCoordinator())
    }
}
