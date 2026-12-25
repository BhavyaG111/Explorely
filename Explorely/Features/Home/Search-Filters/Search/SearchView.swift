//
//  SearchView.swift
//  Explorely
//
//  Created by Bhavya on 08/12/26.
//

import SwiftUI

struct SearchView: View {
    
    // MARK: - PROPERTIES
    @Binding var searchText: String
    private var placeholder: String?
    private var padding: CGFloat
    private var backgroundColor: Color
    private var isFilterHidden: Bool
    private var onFilterPressed: () -> Void?

    // MARK: - INIT Function
    init(placeholder: String?, padding: CGFloat = AppSpacing.medium, searchText: Binding<String>, backgroundColor: Color = Utility.appTheme.backgroundColor, isFilterHidden: Bool = false, onFilterPressed: @escaping () -> Void?) {
        self.placeholder = placeholder
        self.padding = padding
        self.backgroundColor = backgroundColor
        _searchText = searchText
        self.isFilterHidden = isFilterHidden
        self.onFilterPressed = onFilterPressed
    }
    
    // MARK: - BODY
    var body: some View {
        HStack(alignment: .center) {
            searchBarContainer
            if !isFilterHidden {
                filterButton
            }
        }
        .frame(height: 48)
        .frame(maxWidth: .infinity)
        .padding(.horizontal)
        .background(backgroundColor)
    }
    
    var searchBarContainer: some View {
        HStack {
            searchBar
            if !searchText.isEmpty {
                cancelSearchButton
            }
        }
        .padding(AppSpacing.buttonCornerRadius)
        .frame(maxWidth: .infinity)
        .background(backgroundColor)
        .clipShape(Capsule())
        .shadow(color: Utility.appTheme.shadowColor, radius: 2)
    }
    
    var searchBar: some View {
        TextField("Search title", text: $searchText, prompt: Text("\(Image(systemName: "magnifyingglass")) \(placeholder ?? "")").foregroundStyle((Utility.appTheme.placeholderColor)))
            .foregroundStyle(Utility.appTheme.textPrimaryColor)
            .textFieldStyle(.plain)
    }
    
    var filterButton: some View {
        Button {
            onFilterPressed()
        } label: {
            Image(systemName: "slider.horizontal.3")
                .font(AppFonts.heading)
        }
        .padding(AppSpacing.buttonCornerRadius)
        .background(.white)
        .clipShape(.circle)
        .shadow(radius: 2)
    }
    
    var cancelSearchButton: some View {
        Button {
            searchText = ""
        } label: {
            Image(systemName: "xmark.circle.fill")
        }
        .tint(.gray)
    }
}

// MARK: - CUSTOM FUNCTIONS
extension SearchView {
    
}

#Preview {
    VStack {
        SearchView(placeholder: "Search...", searchText: .constant(""), onFilterPressed: { })
        
        SearchView(placeholder: "Search...", searchText: .constant(""), isFilterHidden: true) {
            
        }
    }
}
