//
//  AppDelegate.swift
//  Explorely
//
//  Created by Bhavya on 13/12/26.
//

import Foundation
import UIKit
import SwiftUI

class AppDelegate: NSObject, UIApplicationDelegate {
    
    @AppStorage("Explorely_Theme") var appTheme: String = ""
    @Environment(\.colorScheme) var colorScheme

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions:
            [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        if appTheme.isEmpty { // No stored preference
            Utility.changeAppTheme(theme: colorScheme == .dark ? .dark : .light)
        } else {
            let selectedTheme = AppTheme.getAppTheme(for: appTheme)
            if Utility.appTheme != selectedTheme {
                Utility.changeAppTheme(theme: selectedTheme)
            }
        }
        let appearance = UINavigationBarAppearance()
        appearance.largeTitleTextAttributes = [
            .foregroundColor: Utility.appTheme == .dark ? UIColor.white : UIColor.black]
        UINavigationBar.appearance().standardAppearance  = appearance
        _ = NotificationManager.shared
        return true
    }
}
