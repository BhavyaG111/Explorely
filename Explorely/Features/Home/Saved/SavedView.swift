//
//  SavedView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI

struct SavedView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: SavedViewModel
    @Environment(HomeNavigtionCoordinator.self) private var coordinator

    // MARK: - INIT Function
    init(viewModel: SavedViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        VStack(spacing: 0) {
            if Utility.shared.userType == .guest {
                guestEmptyView
            } else {
                if viewModel.arrSavedTrips.isEmpty {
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
        }
        .background(Utility.appTheme.backgroundColor)
        .overlay {
            if viewModel.isLoading {
                CustomProgressView()
            }
        }
    }
    
    var savedListView: some View {
        List(viewModel.arrSavedTrips.enumerated(), id: \.offset) { offset, element in
            let destination = $viewModel.arrSavedTrips[offset]
            DestinationCardView(destination: destination, isPriceDetailsHidden: true, aspectRatio: 1/0.7, onFavTapped: {} )
                .swipeActions {
                    deleteSavedItemView(for: element)
                }
                .onTapGesture {
                    coordinator.pushVC(.destinationDetails(id: destination.id, details: element))
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Utility.appTheme.backgroundColor)
        }
        .background(Utility.appTheme.backgroundColor)
        .listStyle(.plain)
        .toolbar {
            buttonSearch
            buttonNotifications
        }
    }
    
    var searchFilterView: some View {
        SearchView(placeholder: "Search...", searchText: $viewModel.searchText) {
            coordinator.pushVC(.filters(model: FilterModel()))
        }
    }
    
    var guestEmptyView: some View {
        EmptyContentView(title: "Guest Mode.", subTitle: "Please login to continue.", image: "exclamationmark.bubble", isButtonHidden: false, buttonTitle: "Go to Login") {
         //   appRouter.showOnboarding()
        }
    }
    
    var userEmptyView: some View {
        EmptyContentView(title: "No Saved data Yet!", subTitle: "Your data will appear here.", image: "exclamationmark.bubble", isButtonHidden: true)
    }
  
    var buttonNotifications: some View {
        Button {
            coordinator.pushVC(.notifications)
        } label: {
            Image(systemName: "bell")
                .foregroundStyle(Utility.appTheme.appBlack)
        }
        .buttonStyle(.glassProminent)
        .tint(Utility.appTheme.lightGrayBackgroundColor)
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
extension SavedView {
    
    func deleteSavedItemView(for destination: DestinationModel) -> some View {
        Button {
            
        } label: {
            Image(systemName: "trash")

        }
    }
}

#Preview {
    NavigationStack {
        SavedView(viewModel: SavedViewModel())
            .environment(HomeNavigtionCoordinator())
    }
    
}
