//
//  SheetContent.swift
//  Explorely
//
//  Created by Bhavya on 15/12/26.
//

import Foundation
import SwiftUI

struct ContentSizedSheet<Content: View>: View {
    
    @State private var height: CGFloat = 200
    @ViewBuilder let content: Content

    var body: some View {
        content
            .fixedSize(horizontal: false, vertical: true)
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.height
            } action: { newHeight in
                if newHeight > 0 {
                    height = newHeight
                }
            }
            .presentationDetents([.height(height)])
    }
}
