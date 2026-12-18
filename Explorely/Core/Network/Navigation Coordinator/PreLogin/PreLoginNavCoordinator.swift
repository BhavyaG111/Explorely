//
//  NavigationCoordinator.swift
//  Explorely
//
//  Created by Bhavya on 03/12/26.
//

import Foundation
import SwiftUI

enum PreLoginRoute: Hashable {
    case login
    case forgetPassword
    case signup
}

@Observable final class PreLoginNavCoordinator {
    
    var path: [PreLoginRoute] = []

    func pushVC(_ route: PreLoginRoute) {
        path.append(route)
    }

    func popVC() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeAll()
    }

    func popToVC(_ route: PreLoginRoute) {
        guard let index = path.lastIndex(of: route) else {
            return
        }
        path = Array(path.prefix(through: index))
    }
}

