//
//  AppDelegate.swift
//  Explorely
//
//  Created by Bhavya on 13/12/26.
//

import Foundation
import UIKit

class AppDelegate: NSObject, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions:
            [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        let appearance = UINavigationBarAppearance()
        appearance.largeTitleTextAttributes = [
            .foregroundColor: Utility.appTheme == .dark ? UIColor.white : UIColor.black]
        UINavigationBar.appearance().standardAppearance  = appearance
        
        _ = NotificationManager.shared
        return true
    }
}
