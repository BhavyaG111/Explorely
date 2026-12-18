//
//  FavoriteViewModel.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import Foundation

@Observable class FavoriteViewModel {
    
    // MARK: - PROPERTIES
    // Search Destinations Propeties
    var searchText: String = ""
    var isSearchEnable: Bool = false
    // Loading/Alert Properties
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    // Data Model Properties
    var arrFavorites: [DestinationModel] = []
    var arrFilterFavorites: [DestinationModel] = []
    private(set) var filterOptionModel: FilterModel = FilterModel()
    
    // MARK: - INIT Function
    init() {
      
    }
}

// MARK: - CUSTOM FUNCTIONS
extension FavoriteViewModel {
    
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
            arrFilterFavorites = arrFavorites.filter { destination in
                return (
                    applyFilters(on: destination, isCategorySelected: isCategorySelected, isRatingApplied: isRatingApplied, isPriceApplied: isPriceApplied, isActivitySelected: isActivitySelected, isVisitTimeSelected: isVisitTimeSelected, isCountrySelected: isCountrySelected)
                )
            }
        } else {
            arrFilterFavorites = arrFavorites.filter { destination in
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
    
    // UI - Alert : Set Alert Values and display/hide alert
    private func setupAlertValues(show: Bool, msg: String, type: AlertType) {
        alertInfo = (type: type, msg: msg)
        isAlertPresented = show
    }
}

// MARK: - API FUNCTIONS
extension FavoriteViewModel {
    
}
