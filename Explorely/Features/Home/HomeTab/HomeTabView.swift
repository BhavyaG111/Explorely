//
//  HomeTabView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI

struct HomeTabView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: HomeTabViewModel
    @State private var coordinator = HomeNavigtionCoordinator()
    @Namespace private var destinationNameSpace

    // MARK: - INIT Function
    init(viewModel: HomeTabViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        homeTabView
            .tabViewStyle(.tabBarOnly)
            .onChange(of: viewModel.selectedTab, { oldValue, newValue in
                coordinator.selectedTab = newValue
            })
            .task {
                do {
                    let granted = try await NotificationManager.shared.requestPermission()
                    print("Notification permission:", granted)
                } catch {
                    print("Notification permission error:", error)
                }
            }
    }
    
    var homeTabView: some View {
        TabView(selection: $viewModel.selectedTab) {
            homeTabItem
            FavoriteTabItem
            savedTabItem
            profileTabItem
        }
        .colorScheme(Utility.appTheme == .dark ? .dark : .light)
        .environment(coordinator)
    }
    
    var homeTabItem: some View {
        explorelyTabViewItem(path: $coordinator.explorePath, tabViewItem: .home) {
            HomeView(viewModel: viewModel.homeViewModel)
        }
    }
    
    var FavoriteTabItem: some View {
        explorelyTabViewItem(path: $coordinator.FavoritePath, tabViewItem: .Favorite) {
            FavoriteView(viewModel: viewModel.favViewModel)
        }
    }
    
    var savedTabItem: some View {
        explorelyTabViewItem(path: $coordinator.savedPath, tabViewItem: .saved) {
            SavedView(viewModel: SavedViewModel())
        }
    }
    
    var profileTabItem: some View {
        explorelyTabViewItem(path: $coordinator.profilePath, tabViewItem: .profile) {
            ProfileView(viewModel: ProfileViewModel(authRepository: AuthRepository(), profileRepository: ProfileRepository()))
                .toolbar {
                    buttonNotifications
                }
        }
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
}

// MARK: - CUSTOM FUNCTIONS
extension HomeTabView {
    
    private func explorelyTabViewItem<Content: View>(path: Binding<[HomeRoute]>, tabViewItem: TabViewItems, @ViewBuilder content: () -> Content) -> some View {
        NavigationStack(path: path) {
            content()
                .navigationDestination(for: HomeRoute.self) { route in
                    handleNavigation(route: route)
                }
                .navigationTitle(tabViewItem.title)
                .toolbarTitleDisplayMode(.inlineLarge)
                .toolbarColorScheme(Utility.appTheme == .dark ? .dark : .light, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
        }
        .tabItem {
            Image(systemName: tabViewItem.imageName)
        }
        .tag(tabViewItem)
    }
    
    private func handleNavigation(route: HomeRoute) -> some View {
        Group {
            switch route {
            case .destinationDetails(let id, let details):
                showDestinationDetails(id: id, details: details)
            case .terms(let type):
                showWebPage(pageType: type)
            case .notifications:
                showNotifications()
            case .changePassword:
                showChangePassword()
            case .paymentMethod:
                showPaymentMethods()
            case .settings:
                showSettings()
            case .filters(let filterModel):
                showFilters(filterModel: filterModel)
            case .booking(let destination):
                showBookings(destination: destination)
            case .bookingList:
                showBookingList()
            case .bookingDetails(let bookingModel, let destination):
                showBookingDetails(bookingModel: bookingModel, destination: destination)
            default : Text("Screen Missing")
            }
        }
    }
    
    private func showDestinationDetails(id: UUID, details: DestinationModel?) -> some View {
        DestinationDetailsView(viewModel: DestinationDetailsViewModel(destination: details))
    }
    
    private func showWebPage(pageType: WebViewType) -> some View {
        WebPageView(viewModel: WebPageViewModel(pageType: pageType))
    }
    
    private func showChangePassword() -> some View  {
        ChangePasswordView()
    }
    
    private func showNotifications() -> some View  {
        NotificationsView(viewModel: NotificationsViewModel())
    }
    
    private func showPaymentMethods() -> some View  {
        PaymentMethodsView()
    }
    
    private func showSettings() -> some View  {
        SettingsView(viewModel: SettingViewModel())
    }
    
    private func showBookingList() -> some View {
        BookingListView(viewModel: BookingListViewModel(repository: BookingRepository()))
    }
    
    private func showBookingDetails(bookingModel: BookingModel, destination: DestinationModel) -> some View {
        let viewModel = BookingViewModel(repository: BookingRepository(), destination: bookingModel.destination ?? destination, bookingModel: bookingModel)
        return BookingSummaryView(viewModel: viewModel, bookingNavigatationType: .bookingDetails)
    }
    
    private func showFilters(filterModel: FilterModel) -> some View {
        FiltersView(viewModel: FiltersViewModel(repository: FilterRepository(), filterOptionModel: filterModel, filterApplied: { model in
            if viewModel.selectedTab == .home {
                viewModel.homeViewModel.updateFilterModel(filterOptionModel: model)
            } else if viewModel.selectedTab == .Favorite {
                viewModel.favViewModel.updateFilterModel(filterOptionModel: model)
            }
        }))
    }
    
    private func showBookings(destination: DestinationModel) -> some View {
        BookingView(viewModel: BookingViewModel(repository: BookingRepository(), destination: destination))
    }
}

#Preview {
    HomeTabView(viewModel: HomeTabViewModel(filterRepository: FilterRepository()))
        .environment(AppRouter())
        .environment(HomeNavigtionCoordinator())
        .environment(FavoriteDestinationStore(repository: FavoriteRepository()))
    
}
