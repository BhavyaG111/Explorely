//
//  DestinationCategoryView.swift
//  Explorely
//
//  Created by Bhavya on 08/12/26.
//

import SwiftUI

struct DestinationCategoryView<Content: View>: View {
    
    // MARK: - PROPERTIES
    var padding: CGFloat = AppSpacing.small
    var selectedBgColor: Color = Utility.appTheme.selectionColor
    var unselectedBgColor: Color = Utility.appTheme.lightGrayBackgroundColor
    var selectedTextColor: Color = Utility.appTheme.textHeadlineColor
    var unselectedTextColor: Color = Utility.appTheme.textPrimaryColor
    private(set) var isSelected: Bool = false
    @ViewBuilder let content: () -> Content
    
    // MARK: - BODY
    var body: some View {
        content()
            .padding()
            .padding(.horizontal, padding)
            .foregroundStyle(isSelected ? selectedTextColor : unselectedTextColor)
            .background(isSelected ? selectedBgColor : unselectedBgColor)
            .clipShape(.capsule)
    }
}

#Preview {
    DestinationCategoryView(isSelected: false) {
        Text("Mountains")
    }
}
