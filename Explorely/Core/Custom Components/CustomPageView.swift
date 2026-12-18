//
//  CustomPageView.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import Foundation
import SwiftUI

struct CustomPageView: View {
    
    enum IndicationStyle {
        case shape(shape: IndicationShape)
        case image(name: String)
    }
    
    enum IndicationShape {
        case circle
        case capsule
    }
    
    var totalPages: Int
    var selectedColor: Color = .white
    var unselectedColor: Color = Color.gray.opacity(0.6)
    var selectedIndicatorWidth: CGFloat = 28
    var unSelectedIndicatorWidth: CGFloat = 12
    var indictorHeight: CGFloat = 4
    var indicatorShape: IndicationStyle = .shape(shape: .capsule)
    

    @Binding var selectedPageIndex: Int
    
    var body: some View {
        
        HStack(spacing: 8) {
            ForEach(0..<totalPages, id: \.self) { index in
                Capsule()
                    .fill(selectedPageIndex == index ? selectedColor: unselectedColor)
                    .frame(width: selectedPageIndex == index ? selectedIndicatorWidth : unSelectedIndicatorWidth, height: indictorHeight)
                    .animation(.spring(response: 0.3, dampingFraction: 0.7), value: selectedPageIndex)
                    .onTapGesture {
                        selectedPageIndex = index
                    }
            }
        }
    }
}


