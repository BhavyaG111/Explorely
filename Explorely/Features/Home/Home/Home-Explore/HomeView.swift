//
//  HomeView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI

struct HomeView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: HomeViewModel
    @Environment(HomeNavigtionCoordinator.self) private var coordinator
    @Environment(FavoriteDestinationStore.self) private var favoriteDestinationStore
    
    // MARK: - INIT Function
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        exploreDestinationsView
            .background(Utility.appTheme.backgroundColor)
            .toolbar {
                buttonSearch
                buttonNotifications
            }
            .onChange(of: favoriteDestinationStore.arrFavIds) { oldValue, newValue in
                if viewModel.arrFavoriteIds != newValue {
                    viewModel.updateFavDestinationsList(ids: newValue)
                    viewModel.updateFavStatusForDestinations()
                }
            }
            .onChange(of: viewModel.searchText) { oldValue, newValue in
                viewModel.searchAndFilterDestinations()
            }
    }
    
    var exploreDestinationsView: some View {
        VStack(spacing: 0) {
            if viewModel.isSearchEnable {
                searchFilterView
            }
            ScrollView(.vertical) {
                VStack(spacing: 0) {
                    if !viewModel.filterOptionModel.categories.isEmpty { destinationCategoriesView
                    }
                    popularDestinationListView
                    Section {
                        topDestinationListView
                    } header: {
                        topDestinationHeaderView
                    }
                }
            }
            .refreshable {
                viewModel.getHomeData()
            }
            .scrollIndicators(.hidden)
        }
    }
    
    var searchFilterView: some View {
        SearchView(placeholder: "Search...", searchText: $viewModel.searchText) {
            coordinator.pushVC(.filters(model: viewModel.filterOptionModel))
        }
    }
    
    var destinationCategoriesView: some View {
        ScrollView(.horizontal) {
            HStack {
                ForEach(viewModel.filterOptionModel.categories.enumerated(), id: \.offset) { offset, category in
                    DestinationCategoryView(isSelected: category.isSelected ?? false) {
                        Text(category.name)
                    }
                    .onTapGesture {
                        setSelectedCategory(to: category, at: offset)
                    }
                }
            }
            .padding()
        }
        .background(Utility.appTheme.backgroundColor)
        .scrollIndicators(.hidden)
    }
    
    var popularDestinationListView: some View {
        ScrollView(.horizontal) {
            HStack {
                ForEach(viewModel.arrFilteredDestinations.enumerated(), id: \.offset) { offset, element in
                    if let destination = $viewModel.arrDestinations.first(where: { $0.id == element.id }) {
                        DestinationCardView(destination: destination, onFavTapped: {
                            favoriteDestinationStore.addRemoveFromFav(destination: destination.wrappedValue)
                        })
                        .containerRelativeFrame(.horizontal) { length, _ in
                            return length * 0.6
                        }
                        .onTapGesture {
                            navigtateToDestinationDetails(destinationId: element.id, details: element)
                        }
                    } else {
                        Image(systemName: "rectangle.slash")
                    }
                }
            }
            .padding()
        }
        .background(Utility.appTheme.backgroundColor)
        .scrollIndicators(.hidden)
    }
    
    var topDestinationListView: some View {
        VStack {
            ForEach(viewModel.arrTopDestinations.enumerated(), id: \.offset) { offset, element in
                if let destination = $viewModel.arrDestinations.first(where: { $0.id == element.id }) {
                    DestinationCardView(destination: destination, is3DViewHidden: true, aspectRatio: 1/0.7, onFavTapped: {
                        favoriteDestinationStore.addRemoveFromFav(destination: destination.wrappedValue)
                    })
                    .onTapGesture {
                        navigtateToDestinationDetails(destinationId: element.id, details: element)
                    }
                } else {
                    Image(systemName: "rectangle.slash")
                }
            }
        }
        .padding()
    }
    
    var topDestinationHeaderView: some View {
        HStack {
            Text("Top Destination")
                .font(AppFonts.largeTitle)
                .fontWeight(.medium)
            Spacer()
            Button {
                
            } label: {
                Image(systemName: "arrow.right")
            }
            .padding()
            .background(Utility.appTheme.backgroundColor)
            .clipShape(.circle)
            .shadow(color: Utility.appTheme.shadowColor, radius: 1)
        }
        .foregroundStyle(Utility.appTheme.textPrimaryColor)
        .background(Utility.appTheme.backgroundColor)
        .padding(.top, AppSpacing.small)
        .padding(.horizontal)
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
extension HomeView {
    
    // Select Category
    func setSelectedCategory(to category: DestinationCategory, at index: Int) {
        viewModel.setSelectedCategory(at: index)
    }
    
    // Navigate To destination details
    func navigtateToDestinationDetails(destinationId: UUID, details: DestinationModel) {
        if let selectedIndex = viewModel.arrDestinations.firstIndex(where: { $0.id == destinationId }) {
            var selectedDestination = viewModel.arrDestinations[selectedIndex]
            let isVisitTimeEmpty = (selectedDestination.displayVisitTime ?? []).isEmpty
            let isActivitiesEmpty = (selectedDestination.displayVisitTime ?? []).isEmpty
            if isVisitTimeEmpty || isActivitiesEmpty {
                let arrVisitTime = viewModel.filterOptionModel.visitTime.filter {
                    selectedDestination.bestSeasons?.contains($0.id) ?? false
                }
                let arrActivities = viewModel.filterOptionModel.activities.filter {
                    selectedDestination.activities?.contains($0.id) ?? false
                }
                selectedDestination.displayVisitTime = arrVisitTime
                selectedDestination.displayActivities = arrActivities
                viewModel.arrDestinations[selectedIndex] = selectedDestination
            }
            coordinator.pushVC(.destinationDetails(id: selectedDestination.id, details: selectedDestination))
        } else {
            coordinator.pushVC(.destinationDetails(id: destinationId, details: details))
        }
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel(repository: HomeRepository(), filterOptionModel: FilterModel()))
        .environment(HomeNavigtionCoordinator())
        .environment(FavoriteDestinationStore(repository: FavoriteRepository()))
}
