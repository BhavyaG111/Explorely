//
//  CustomViewModifiers.swift
//  Explorely
//
//  Created by Bhavya on 02/12/26.
//

import Foundation
import SwiftUI

struct TextFieldModifier: ViewModifier {
    
    var font = AppFonts.heading
    var textColor = Utility.appTheme.textPrimaryColor
    var padding = AppSpacing.small
    var showBottomBorder: Bool = true
    
    func body(content: Content) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            content
            .font(font)
            .padding(padding)
            .foregroundStyle(textColor)
            if showBottomBorder {
                Divider()
                    .foregroundStyle(.accent)
                    .frame(height: 2)
                    .padding(.horizontal, padding)
            }
        }
    }
}

struct RoundedButtonModifier: ViewModifier {
    
    var font = AppFonts.heading
    var fontColor = Utility.appTheme.textHeadlineColor
    var backgroundColor = Utility.appTheme.accentColor
    var padding = AppSpacing.small
    
    func body(content: Content) -> some View {
        content
            .font(font)
            .foregroundStyle(fontColor)
            .padding()
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .clipShape(Capsule())
    }
}



struct ListViewModifier<T: Identifiable, row: View>: ViewModifier {
    
    var title: String
    var titleDisplayMode: NavigationBarItem.TitleDisplayMode = .inline
    var showListRowSeparator: Bool = false
    var showScrollBackground: Bool = false
    var arrayItems: [T]
    var rowContent: ((T) -> row)
    
    func body(content: Content) -> some View {
        List(arrayItems) { item in
            rowContent(item)
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .listRowSeparator(showListRowSeparator ? .visible : .hidden)
        .scrollContentBackground(showScrollBackground ? .visible : .hidden)
        .listStyle(.plain)
    }
}

