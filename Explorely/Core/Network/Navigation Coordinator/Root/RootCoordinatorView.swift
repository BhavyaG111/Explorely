//
//  RootCoordinatorView.swift
//  Explorely
//
//  Created by Bhavya on 06/12/26.
//

import Foundation
import SwiftUI
import Supabase

enum AppModule {
    case preLogin
    case home
}

@MainActor
@Observable final class AppRouter {
    
    var currentModule: AppModule = .preLogin
    var isCheckingAuth: Bool = true
    
    @ObservationIgnored private var authListernerTask: Task<Void, Never>?
    
    private let authRepository: AuthRepository
    
    @MainActor
    init() {
        self.authRepository = AuthRepository()
    }
    
    func showHome() {
        currentModule = .home
    }
    
    func showOnboarding() {
        currentModule = .preLogin
    }
    
    func checkAuthentiation() async {
        let isLoggedIn = await authRepository.isUserLoggedIn()
        defer {
            isCheckingAuth = false
        }
        if isLoggedIn {
            showHome()
        } else {
            showOnboarding()
        }
    }
    
    func startListeningAuthChanges() {
        if authListernerTask == nil {
            authListernerTask = Task {
                let events = await authRepository.authStatuChanges()
                for await (event, session) in events {
                    switch event {
                    case .initialSession:
                        if session != nil {
                            showHome()
                        } else {
                            showOnboarding()
                        }
                        isCheckingAuth = false
                    case .signedOut, .userDeleted:
                        showOnboarding()
                    case .signedIn:
                        showHome()
                    default:
                        break
                    }
                }
            }
        }
        
    }
}

struct RootCoordinatorView: View {
    
    @State private var router = AppRouter()
    @State private var favoriteDestinationStore = FavoriteDestinationStore(repository: FavoriteRepository())
    
    var body: some View {
        Group {
            if router.isCheckingAuth {
                withAnimation(.easeOut) {
                    SplashScreenView()
                }
            } else {
                switch router.currentModule {
                case .preLogin:
                    PreLoginNavCoordinatorView()
                case .home:
                    // Module A's NavigationStack is completely removed from memory,
                    // and Module B becomes the new base view
                    HomeTabView(viewModel: HomeTabViewModel(filterRepository: FilterRepository()))
                }
            }
        }
        .task {
            router.startListeningAuthChanges()
        }
        .environment(router)
        .environment(favoriteDestinationStore)
        .animation(.default, value: router.currentModule)
    }    
}
