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
    @AppStorage("Explorely_Theme") var appTheme: String = ""

    // MARK: - INIT Function
    init(viewModel: SettingViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        settingContainerView
            .scrollContentBackground(.hidden)
            .background(Utility.appTheme.backgroundSecondaryColor)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
    }
    
    
    var settingContainerView: some View {
        Form {
            Section {
                themeView
            }
        }
    }
    
    var themeView: some View {
        VStack {
            Toggle(isOn: $viewModel.isDarkMode) {
                Text("Dark Mode")
                    .font(AppFonts.title)
            }
            .onChange(of: viewModel.isDarkMode) { oldValue, newValue in
                let theme: AppTheme = newValue ? .dark : .light
                appTheme = theme.storageValue
                Utility.changeAppTheme(theme: theme)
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
