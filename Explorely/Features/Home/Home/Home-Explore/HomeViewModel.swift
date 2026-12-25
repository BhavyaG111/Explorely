//
//  HomeViewModel.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import Foundation

@MainActor
@Observable class HomeViewModel {
 
    // MARK: - PROPERTIES
    // Repository Properties
    private(set) var repository: HomeRepository
    // Loading/Alert Properties
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    // Search Destinations Propeties
    var searchText: String = ""
    var isSearchEnable: Bool = false
    // Fav Destinations Properties
    private(set) var arrFavoriteIds: Set<UUID> = Set<UUID>()
    // Data Model Properties
    private(set) var filterOptionModel: FilterModel = FilterModel()
    var arrDestinations: [DestinationModel] = []
    var arrFilteredDestinations: [DestinationModel] = []
    var arrTopDestinations: [DestinationModel] {
        return arrFilteredDestinations.filter { $0.isFeatured ?? false }
    }

    // MARK: - INIT Function
    init(repository: HomeRepository, filterOptionModel: FilterModel) {
        self.repository = repository
        self.filterOptionModel = filterOptionModel
        getHomeData()
    }
}

// MARK: - CUSTOM FUNCTIONS
extension HomeViewModel {
    
    // UI & Data : Get Home List Data
    func getHomeData() {
        Task {
            await apiGetDestinations()
        }
    }
    
    // Filter: Update Filter option Model
    func updateFilterModel(filterOptionModel: FilterModel) {
        self.filterOptionModel = filterOptionModel
        searchAndFilterDestinations()
    }
    
    // Search & Filter: filter results based on the search Text and filter applied
    func searchAndFilterDestinations() {
        let isCategorySelected = !filterOptionModel.selectedCategoriesIds.isEmpty
        let isRatingApplied = (filterOptionModel.selectedRatings ?? 0) > 0
        let isPriceApplied = (filterOptionModel.selectedPrice ?? 0) > 0
        let isActivitySelected = !filterOptionModel.selectedActivitiesIds.isEmpty
        let isVisitTimeSelected = !filterOptionModel.selectedVisitTimeIds.isEmpty
        let isCountrySelected = !filterOptionModel.selectedCountriesNames.isEmpty
        
        if searchText.isEmpty {
            arrFilteredDestinations = arrDestinations.filter { destination in
                return (
                    applyFilters(on: destination, isCategorySelected: isCategorySelected, isRatingApplied: isRatingApplied, isPriceApplied: isPriceApplied, isActivitySelected: isActivitySelected, isVisitTimeSelected: isVisitTimeSelected, isCountrySelected: isCountrySelected)
                )
            }
        } else {
            arrFilteredDestinations = arrDestinations.filter { destination in
                return (
                    (destination.name.lowercased().contains(searchText.lowercased()) || //Search Text
                    (destination.country ?? "").lowercased().contains(searchText.lowercased())) && //Search Text
                    applyFilters(on: destination, isCategorySelected: isCategorySelected, isRatingApplied: isRatingApplied, isPriceApplied: isPriceApplied, isActivitySelected: isActivitySelected, isVisitTimeSelected: isVisitTimeSelected, isCountrySelected: isCountrySelected)
                )
            }
        }
    }
    
    // Filter: To check if destination contain the filter ; returns true if no filter applied
    private func applyFilters(on destination: DestinationModel, isCategorySelected: Bool, isRatingApplied: Bool, isPriceApplied: Bool, isActivitySelected: Bool, isVisitTimeSelected: Bool, isCountrySelected: Bool) -> Bool  {
        let categoryFilterResult = isCategorySelected ? (filterOptionModel.selectedCategoriesIds.contains(destination.category?.id ?? UUID() )) : true
        let ratingFilterResult = isRatingApplied ? ((destination.ratings ?? 0) <= filterOptionModel.selectedRatings ?? 0) : true
        let priceFilterResult = isPriceApplied ? ((destination.price ?? 0) <= filterOptionModel.selectedPrice ?? 0) : true
        let activitiesFilterResult = isActivitySelected ? ((filterOptionModel.selectedActivitiesIds.filter({ id in
            return destination.activities?.contains(id) ?? false
        })).count > 0) : true
        let visitTimeFilterResult = isVisitTimeSelected ? ((filterOptionModel.selectedVisitTimeIds.filter({ id in
            return destination.bestSeasons?.contains(id) ?? false
        })).count > 0) : true
        let countryFilterResult = isCountrySelected ? ((filterOptionModel.selectedCountriesNames.filter({ name in
            return destination.country?.lowercased().contains(name) ?? false
        })).count > 0) : true

        return (
            categoryFilterResult && //Categories filter
            ratingFilterResult && //Ratings filter
            priceFilterResult && //Price filter
            activitiesFilterResult && //Activity filter
            visitTimeFilterResult && //Visit time/Best season filter
            countryFilterResult // Country filter
        )
    }
    
    // Favourite: Update Fav List
    func updateFavDestinationsList(ids: Set<UUID>) {
        arrFavoriteIds = ids
    }
    
    // Favourite: Update Fav Status for destinations
    func updateFavStatusForDestinations() {
        let isFavEmpty: Bool = arrFavoriteIds.isEmpty
        arrDestinations = arrDestinations.map {
            var destination = $0
            destination.isFav = isFavEmpty ? false : (arrFavoriteIds.contains(destination.id))
            return destination
        }
    }
    
    // UI & Data - Cayegories : Select / Deselect categories and filter data based on categories selected
    func setSelectedCategory(at index: Int) {
        let isSelected = filterOptionModel.categories[index].isSelected ?? false
        filterOptionModel.categories[index].isSelected = !isSelected
        sortSelectedCategoryBySelection()
        searchAndFilterDestinations()
    }
    
    // UI - Sort by Selected category and then unselected
    func sortSelectedCategoryBySelection() {
//        filterOptionModel.categories = filterOptionModel.categories.sorted(by: {
//            ($0.isSelected ?? true) && !($1.isSelected ?? true )
//        })
    }
    
    // UI - Alert : Set Alert Values and display/hide alert
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
}

// MARK: - API FUNCTIONS
extension HomeViewModel {
    
    // API: To Get List of Destinations
    private func apiGetDestinations() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
          arrDestinations = try await repository.getPopularDestinations()
            updateFavStatusForDestinations()
            sortSelectedCategoryBySelection()
            searchAndFilterDestinations()
        } catch {
            setupAlertValues(show: true, msg: error.localizedDescription, type: .error)
        }
    }
}
