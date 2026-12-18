//
//  FiltersView.swift
//  Explorely
//
//  Created by Bhavya on 08/12/26.
//

import SwiftUI

struct FiltersView: View {
    
    // MARK: - PROPERTIES
    @State var viewModel: FiltersViewModel
    @Environment(HomeNavigtionCoordinator.self) private var coordinator

    // MARK: - INIT Function
    init(viewModel: FiltersViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        filterListView
            .contentMargins(.top, AppSpacing.medium) // Removes the top gap
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                Button {
                    resetFilters()
                } label: {
                    Text("Reset")
                }
                
                Button {
                 applyFilters()
                } label: {
                    Text("Apply")
                }
                .tint(Utility.appTheme.accentColor)
            }
            .alert("", isPresented: $viewModel.isAlertPresented) {
                Button("Ok") { }
            } message: {
                Text(viewModel.alertInfo.msg)
            }
            .preferredColorScheme(Utility.appTheme == .dark ? .dark : .light)
    }
    
    var filterListView: some View {
        Form {
            Group {
                if viewModel.isLoading { ProgressView() }
                if !viewModel.filterOptionModel.categories.isEmpty { destinationCategoryView }
                ratingsView
                priceView
                if !viewModel.filterOptionModel.activities.isEmpty { activitiesView }
                if !viewModel.filterOptionModel.visitTime.isEmpty { bestTimeToVisitView }
                if !viewModel.filterOptionModel.countries.isEmpty { countryView }
            }
            .listRowBackground(Utility.appTheme.backgroundColor)
        }
        .scrollContentBackground(.hidden)
        .background(Utility.appTheme.backgroundSecondaryColor)
    }
    
    var destinationCategoryView: some View {
        VStack(alignment: .leading) {
            Text("Destination Type")
                .font(AppFonts.heading)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
            
            VStack(alignment: .leading) {
                FlowLayout(spacing: AppSpacing.small, lineSpacing: AppSpacing.small) {
                    ForEach(viewModel.filterOptionModel.categories.enumerated(), id: \.offset) { offset, category in
                        DestinationCategoryView( isSelected: category.isSelected ?? false) {
                            Text(category.name)
                        }
                        .onTapGesture {
                            viewModel.setSelectedCategory(at: offset)
                        }
                    }
                }
            }
        }
    }
    
    var priceView: some View {
        return VStack(alignment: .leading) {
            Text("Price")
                .font(AppFonts.heading)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
            Text("\(Text(viewModel.minPrice, format: .currency(code: "USD").precision(.fractionLength(0...2)))) - \(Text(viewModel.selectedPrice, format: .currency(code: "USD").precision(.fractionLength(0...2))))")
                .font(AppFonts.body)
                .foregroundStyle(Utility.appTheme.textSecondayColor)
            Slider(value: $viewModel.selectedPrice, in: viewModel.minPrice...viewModel.filterOptionModel.maxPrice, step: 1) { _ in
                viewModel.filterOptionModel.selectedPrice = viewModel.selectedPrice
            }
        }
    }
    
    var activitiesView: some View {
        VStack(alignment: .leading) {
            Text("Activities")
                .font(AppFonts.heading)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)

            VStack(alignment: .leading) {
                FlowLayout(spacing: AppSpacing.small, lineSpacing: AppSpacing.small) {
                    ForEach(viewModel.filterOptionModel.activities.enumerated(), id: \.offset) { offset, activity in
                        DestinationCategoryView( isSelected: activity.isSelected ?? false) {
                            Text(activity.name)
                        }
                        .onTapGesture {
                            viewModel.setSelectedActivity(at: offset)
                        }
                    }
                }
            }
        }
    }
    
    var ratingsView: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .firstTextBaseline) {
                Text("Ratings")
                    .font(AppFonts.heading)
                    .foregroundStyle(Utility.appTheme.textPrimaryColor)
                Text("(upto)")
                    .font(AppFonts.body)
                    .foregroundStyle(Utility.appTheme.textSecondayColor)
            }
            VStack(alignment: .leading) {
                FlowLayout(spacing: AppSpacing.small, lineSpacing: AppSpacing.medium) {
                    ForEach(viewModel.arrRatings, id: \.self) { rating in
                        let isSelected = (Double(rating) == (viewModel.filterOptionModel.selectedRatings ?? 0))
                        DestinationCategoryView( isSelected: isSelected) {
                            HStack {
                                Text("\(rating)")
                                Image(systemName: "star.fill")
                                    .foregroundStyle(.yellow)
                            }
                        }
                        .onTapGesture {
                            viewModel.setSelectedRatings(rating: Double(rating))
                        }
                    }
                }
            }
        }
    }
    
    var countryView: some View {
        VStack(alignment: .leading) {
            Text("Country")
                .font(AppFonts.heading)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)

            VStack(alignment: .leading) {
                FlowLayout(spacing: AppSpacing.small, lineSpacing: AppSpacing.small) {
                    ForEach(viewModel.filterOptionModel.countries.enumerated(), id: \.offset) { offset, country in
                        DestinationCategoryView( isSelected: country.isSelected ?? false) {
                            Text(country.name)
                        }
                        .onTapGesture {
                            viewModel.setSelectedCountry(at: offset)
                        }
                    }
                }
            }
        }
    }
    
    var bestTimeToVisitView: some View {
        VStack(alignment: .leading) {
            Text("Best time to visit")
                .font(AppFonts.heading)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)

            VStack(alignment: .leading) {
                FlowLayout(spacing: AppSpacing.small, lineSpacing: AppSpacing.small) {
                    ForEach(viewModel.filterOptionModel.visitTime.enumerated(), id: \.offset) { offset, visitTime in
                        DestinationCategoryView( isSelected: visitTime.isSelected ?? false) {
                            Text(visitTime.name)
                        }
                        .onTapGesture {
                            viewModel.setSelectedVisitTime(at: offset)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension FiltersView {
    
    func applyFilters() {
        viewModel.filterApplied?(viewModel.filterOptionModel)
        coordinator.popVC()
    }
        
    func resetFilters() {
        var model = viewModel.filterOptionModel
        model.selectedPrice = model.maxPrice
        model.selectedRatings = 5
        model.categories =  model.categories.map {
            var obj = $0
            obj.isSelected = false
            return obj
        }
        model.countries =  model.countries.map {
            var obj = $0
            obj.isSelected = false
            return obj
        }
        model.activities =  model.activities.map {
            var obj = $0
            obj.isSelected = false
            return obj
        }
        model.visitTime =  model.visitTime.map {
            var obj = $0
            obj.isSelected = false
            return obj
        }
        viewModel.filterOptionModel = model
    }
}

#Preview {
    NavigationStack {
        FiltersView(viewModel: FiltersViewModel(repository: FilterRepository(), filterOptionModel: FilterModel(), filterApplied: { _ in }))
            .environment(HomeNavigtionCoordinator())
    }
}
