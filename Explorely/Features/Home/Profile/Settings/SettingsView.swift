//
//  SettingsView.swift
//  Explorely
//
//  Created by Bhavya on 05/12/26.
//

import SwiftUI

struct SettingsView: View {
    
    // MARK: - PROPERTIES
    @State private var viewModel: SettingViewModel
    
    // MARK: - INIT Function
    init(viewModel: SettingViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        settingContainerView
            .scrollContentBackground(.hidden)
            .background(Utility.appTheme.backgroundColor)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
    }
    
    
    var settingContainerView: some View {
        Form {
            themeView
        }
    }
    
    var themeView: some View {
        VStack {
            Toggle(isOn: $viewModel.isDarkMode) {
                Text("Dark Mode")
                    .font(AppFonts.title)
            }
            .onChange(of: viewModel.isDarkMode) { oldValue, newValue in
                Utility.changeAppTheme(theme:  newValue ? .dark : .light)
            }
            
        }
    }
}

// MARK: - CUSTOM FUNCTIONS
extension SettingsView {
    
}


#Preview {
    SettingsView(viewModel: SettingViewModel())
}
