//
//  ProgressView.swift
//  Explorely
//
//  Created by Bhavya on 09/12/26.
//

import SwiftUI

struct CustomProgressView: View {
    
    private var backgroundColor: Color
    
    init(backgroundColor: Color = Utility.appTheme.backgroundColor) {
        self.backgroundColor = backgroundColor
    }
    
    var body: some View {
        ProgressView()
            .tint(.white)
            .frame(width: 120, height: 120)
            .background(
                (Utility.appTheme == .light ? Color.black : Color.white).opacity(0.2)
                .glassEffect(.identity)
            )
            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
          
    }
}

#Preview {
    CustomProgressView()
}
