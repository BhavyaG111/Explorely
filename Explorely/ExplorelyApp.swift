//
//  ExplorelyApp.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import SwiftUI

@main
struct ExplorelyApp: App {

    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            RootCoordinatorView()
        }
    }
}


