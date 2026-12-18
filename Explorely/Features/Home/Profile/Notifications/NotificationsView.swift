//
//  NotificationsView.swift
//  Explorely
//
//  Created by Bhavya on 05/12/26.
//

import SwiftUI

struct NotificationsView: View {
    
    // MARK: - PROPERTIES
    @State private var viewModel: NotificationsViewModel
    
    // MARK: - INIT Function
    init(viewModel: NotificationsViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        Group {
            if viewModel.arrNotifications.isEmpty {
                userEmptyView
            } else {
                notificationsListView
            }
        }
        .overlay {
            if viewModel.isLoading {
                CustomProgressView()
            }
        }
    }
    
    var notificationsListView: some View {
        List(viewModel.arrNotifications, id: \.self) { noti in
            VStack(alignment: .leading, spacing: AppSpacing.small) {
                Text("Booking Update.")
                    .font(AppFonts.heading)
                    .foregroundStyle(Utility.appTheme.textPrimaryColor)
                
                Text("Your booking has been confirmed.")
                    .font(AppFonts.body)
                    .foregroundStyle(Utility.appTheme.textSecondayColor)
            }
            .listRowBackground(Utility.appTheme.backgroundColor)
            .listRowSeparatorTint(Utility.appTheme.backgroundSecondaryColor)
        }
        .scrollContentBackground(.hidden)
        .background(Utility.appTheme.backgroundSecondaryColor)
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Notifications")
        .refreshable {
            viewModel.getNotifications()
        }
    }
    
    var userEmptyView: some View {     EmptyContentView(title: "No Notifications Yet!", subTitle: "Your notifications will appear here.", image: "exclamationmark.bubble", isButtonHidden: true)
    }
}

#Preview {
    NavigationStack {
        NotificationsView(viewModel: NotificationsViewModel())
    }
}
