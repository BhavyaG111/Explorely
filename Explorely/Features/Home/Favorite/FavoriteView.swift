//
//  FavoriteView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI

struct FavoriteView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: FavoriteViewModel
    @Environment(HomeNavigtionCoordinator.self) private var coordinator
    @Environment(FavoriteDestinationStore.self) private var favoriteDestinationStore
    @Environment(AppRouter.self) private var appRouter

    // MARK: - INIT Function
    init(viewModel: FavoriteViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        Group {
            if Utility.shared.userType == .guest {
                guestEmptyView
            } else {
                if viewModel.arrFavorites.isEmpty {
                    userEmptyView
                } else {
                    VStack {
                        if viewModel.isSearchEnable {
                            searchFilterView
                        }
                        favListView
                    }
                }
            }
        }
        .background(Utility.appTheme.backgroundColor)
        .task {
            await favoriteDestinationStore.getFavDestinations()
        }
        .onChange(of: favoriteDestinationStore.arrFavDestinations, { oldValue, newValue in
            viewModel.arrFavorites = newValue
            viewModel.searchAndFilterDestinations()
        })
        .onChange(of: viewModel.searchText) { oldValue, newValue in
            viewModel.searchAndFilterDestinations()
        }
        .overlay {
            if favoriteDestinationStore.isLoading {
                CustomProgressView()
            }
        }
        .alert(viewModel.alertInfo.type.title, isPresented: $viewModel.isAlertPresented) {
        
        } message: {
            Text(viewModel.alertInfo.msg)
        }
        .preferredColorScheme(Utility.appTheme == .dark ? .dark : .light)
    }
    
    var favListView: some View {
        List(viewModel.arrFilterFavorites.enumerated(), id: \.offset) { offset, element in
            if let destination = $viewModel.arrFavorites.first(where: { $0.id == element.id }) {
                DestinationCardView(destination: destination, isPriceDetailsHidden: true, aspectRatio: 1/0.7)
                    .onTapGesture {
                        coordinator.pushVC(.destinationDetails(id: destination.id, details: element))
                    }
                    .listRowSeparator(.hidden)
                    .listRowBackground(Utility.appTheme.backgroundColor)
                    .swipeActions {
                        deleteFavItemView(for: element)
                    }
            } else {
                Image(systemName: "rectangle.slash")
            }
        }
        .listStyle(.plain)
        .toolbar {
            buttonSearch
            buttonNotifications
        }
        .refreshable {
            await favoriteDestinationStore.getFavDestinations()
        }
    }
    
    var searchFilterView: some View {
        SearchView(placeholder: "Search...", searchText: $viewModel.searchText) {
            coordinator.pushVC(.filters(model: viewModel.filterOptionModel))
        }
    }
    
    var guestEmptyView: some View {
        EmptyContentView(title: "Guest Mode.", subTitle: "Please login to continue.", image: "exclamationmark.bubble", isButtonHidden: false, buttonTitle: "Go to Login") {
            appRouter.showOnboarding()
        }
    }
    
    var userEmptyView: some View {
        EmptyContentView(title: "No Favorites Yet!", subTitle: "Your favorite destinations will appear here.", image: "exclamationmark.bubble", isButtonHidden: true)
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
extension FavoriteView {
    
    func deleteFavItemView(for destination: DestinationModel) -> some View {
        Button(role : .destructive) {
            var dest = destination
            dest.isFav = false
            favoriteDestinationStore.addRemoveFromFav(destination: dest)
        } label: {
            Image(systemName: "trash")
        }
    }
}

#Preview {
    FavoriteView(viewModel: FavoriteViewModel())
        .environment(HomeNavigtionCoordinator())
        .environment(AppRouter())
        .environment(FavoriteDestinationStore(repository: FavoriteRepository()))
}
