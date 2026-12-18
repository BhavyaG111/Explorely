//
//  SwiftUIView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI

struct GlassEffectInfoView: View {
    
    private let image: Image?
    private var imageColor: Color = Utility.appTheme.appWhite
    private var text: String?
    private var textFont = AppFonts.heading
    private var textColor: Color = Utility.appTheme.appWhite
    private var glassTint: Color = Utility.appTheme.appBlack.opacity(0.3)
    private var onTap: ( () -> Void)?
    
    init(image: Image? = nil, imageColor: Color = Utility.appTheme.appWhite, text: String? = nil, textFont: Font = AppFonts.body, textColor: Color = Utility.appTheme.appWhite, glassTint: Color = Utility.appTheme.appBlack.opacity(0.4),  onTap: ( () -> Void)? = nil) {
        self.image = image
        self.imageColor = imageColor
        self.textFont = textFont
        self.textColor = textColor
        self.text = text
        self.glassTint = glassTint
        self.onTap = onTap
    }

    var body: some View {
        Button {
            onTap?()
        } label: {
            HStack(alignment: .center) {
                if let image = image {
                    image
                        .font(AppFonts.heading)
                        .padding(AppSpacing.small)
                        .glassEffect()
                        .foregroundStyle(imageColor)
                }
                if let text = text, !text.isEmpty {
                    Text(text)
                        .font(textFont)
                        .padding(.leading, image == nil ? AppSpacing.small : -2)
                        .padding(.trailing, AppSpacing.small)
                        .padding(.vertical, image == nil ? AppSpacing.small : 0)
                        .foregroundStyle(textColor)
                }
            }
            .padding(AppSpacing.xSmall)
            .bold()
            .glassEffect(.regular.tint(glassTint).interactive())
        }
    }
}

#Preview {
    VStack {
        GlassEffectInfoView(image: .init(systemName: "scale.3d"), text: "3D View")
        
        GlassEffectInfoView(text: "3D View")

        GlassEffectInfoView(image: .init(systemName: "scale.3d"))

    }
}
