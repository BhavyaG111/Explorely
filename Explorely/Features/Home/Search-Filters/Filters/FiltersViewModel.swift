//
//  FiltersViewModel.swift
//  Explorely
//
//  Created by Bhavya on 08/12/26.
//

import Foundation
@Observable class FiltersViewModel {
 
    // MARK: - PROPERTIES
    private(set) var repository: FilterRepository
    var minPrice: Double = 10
    var filterOptionModel: FilterModel = FilterModel()
    var arrRatings: [Int] = Array(1...5)
    var selectedPrice: Double = 0
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    var filterApplied: ((FilterModel) -> Void)?
    
    // MARK: - INIT Function
    init(repository: FilterRepository, filterOptionModel: FilterModel, filterApplied: ((FilterModel) -> Void)?) {
        self.repository = repository
        self.filterApplied = filterApplied
        Task {
            if filterOptionModel.isEmpty() {
                await apiGetDestinationFilters()
            } else {
                self.filterOptionModel = filterOptionModel
                setSelectedPrice()
            }
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension FiltersViewModel {
    
    // Set Selected Category for Index
    func setSelectedCategory(at index: Int) {
        let isSelected = filterOptionModel.categories[index].isSelected ?? false
        filterOptionModel.categories[index].isSelected = !isSelected
    }
    
    // Set Selected Activity for Index
    func setSelectedActivity(at index: Int) {
        let isSelected = filterOptionModel.activities[index].isSelected ?? false
        filterOptionModel.activities[index].isSelected = !isSelected
    }
    
    // Set Selected Best Visit time for Index
    func setSelectedVisitTime(at index: Int) {
        let isSelected = filterOptionModel.visitTime[index].isSelected ?? false
        filterOptionModel.visitTime[index].isSelected = !isSelected
    }
    
    // Set Selected Country time for Index
    func setSelectedCountry(at index: Int) {
        let isSelected = filterOptionModel.countries[index].isSelected ?? false
        filterOptionModel.countries[index].isSelected = !isSelected
    }
    
    // Set Selected Ratings
    func setSelectedRatings(rating: Double) {
        filterOptionModel.selectedRatings = rating
    }
    
    // If price is selected set selected Price otherwise select the default price (max price value)
    private func setSelectedPrice() {
        let maxPrice = filterOptionModel.maxPrice <= 0 ? 5000 : (filterOptionModel.maxPrice)
        let selectedPriceFilter = (filterOptionModel.selectedPrice ?? 0)
        self.selectedPrice =  selectedPriceFilter <= 0 ? maxPrice : selectedPriceFilter
    }
}

// MARK: - API FUNCTIONS
extension FiltersViewModel {
    
    private func apiGetDestinationFilters() async {
        isLoading = true
        defer {
            isLoading = false
        }
        do {
            filterOptionModel = try await repository.filterOptions()
            setSelectedPrice()
        } catch {
            alertInfo = (type: .error, msg: error.localizedDescription)
        }
    }
}
