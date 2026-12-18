//
//  AppFonts.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import Foundation
import SwiftUI

enum AppFonts {
    
    static let ExtraLargeTitle = Font.system(
            size: 40,
            weight: .bold,
            design: .rounded
        )
    
    static let largeTitle = Font.system(
            size: 30,
            weight: .bold,
            design: .rounded
        )

        static let title = Font.system(
            size: 22,
            weight: .bold,
            design: .rounded
        )

        static let heading = Font.system(
            size: 18,
            weight: .semibold
        )

        static let body = Font.system(
            size: 15,
            weight: .regular
        )

        static let caption = Font.system(
            size: 13,
            weight: .regular
        )
    
    static let textInput = Font.system(
        size: 16,
        weight: .regular
    )
}
