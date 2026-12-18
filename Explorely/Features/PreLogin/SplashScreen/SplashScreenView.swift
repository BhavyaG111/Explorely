//
//  SplashScreenView.swift
//  Explorely
//
//  Created by Bhavya on 13/12/26.
//

import SwiftUI

struct SplashScreenView: View {
    
    var body: some View {
        ZStack(alignment: .center) {
            Color.accent.ignoresSafeArea()
            
            Image(.appLaunch)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
        .background(Color.accent)
              .preferredColorScheme(.light)
    }
}

#Preview {
    SplashScreenView()
}
