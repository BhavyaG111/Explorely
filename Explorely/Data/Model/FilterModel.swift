//
//  FilterModel.swift
//  Explorely
//
//  Created by Bhavya on 09/12/26.
//

import Foundation


struct FilterModel: Codable, Hashable, Equatable {
    
    var maxPrice: Double
    var countries: [FilterDataModel]
    var activities: [FilterDataModel]
    var visitTime: [FilterDataModel]
    var categories: [DestinationCategory]
    
    var selectedPrice: Double?
    var selectedRatings: Double? = 5

    var selectedCategories: [DestinationCategory] {
        return categories.filter {$0.isSelected ?? false }
    }
    var selectedCategoriesIds: [UUID] {
        return selectedCategories.map { return $0.id }
    }
    var selectedActivities: [FilterDataModel] {
        return activities.filter {$0.isSelected ?? false }
    }
    var selectedActivitiesIds: [UUID] {
        return selectedActivities.map { return $0.id }
    }
    var selectedCountries: [FilterDataModel] {
        return countries.filter {$0.isSelected ?? false }
    }
    var selectedCountriesNames: [String] {
        return selectedCountries.map { return $0.name.lowercased() }
    }
    var selectedVisitTime: [FilterDataModel] {
        return visitTime.filter {$0.isSelected ?? false }
    }
    var selectedVisitTimeIds: [UUID] {
        return selectedVisitTime.map { return $0.id }
    }
    init() {
        self.maxPrice = 5000
        selectedPrice = maxPrice
        self.selectedRatings = 5
        self.countries = []
        self.activities = []
        self.visitTime = []
        self.categories = []
    }
    
    init(maxPrice: Double, countries: [FilterDataModel], activities: [FilterDataModel], visitTime: [FilterDataModel], categories: [DestinationCategory]) {
        self.maxPrice = maxPrice
        self.countries = countries
        self.activities = activities
        self.visitTime = visitTime
        self.categories = categories
    }
    
    /// Data Empty from Backend
    func isEmpty() -> Bool {
        return (
            self.maxPrice == 0 &&
            self.countries == [] &&
            self.activities == [] &&
            self.visitTime == [] &&
            self.categories == []
        )
    }
    
    static func == (lhs: Self, rhs: Self) -> Bool {
        return (
            lhs.maxPrice == rhs.maxPrice &&
            lhs.countries == rhs.countries &&
            lhs.activities == rhs.activities &&
            lhs.visitTime == rhs.visitTime &&
            lhs.categories == rhs.categories 
        )
    }
}

struct FilterDataModel: Codable, Identifiable, Equatable, Hashable {
    
    var id: UUID
    var name: String
    var isSelected: Bool? = false
    
    init(id: UUID, name: String, isSelected: Bool = false) {
        self.id = id
        self.name = name
        self.isSelected = isSelected
    }
}
