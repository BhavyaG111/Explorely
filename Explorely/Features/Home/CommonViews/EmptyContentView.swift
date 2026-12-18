//
//  EmptyContentView.swift
//  Explorely
//
//  Created by Bhavya on 17/12/26.
//

import SwiftUI

struct EmptyContentView: View {
     
    private var title: String
    private var titleFont: Font
    private var subTitle: String
    private var subTitleFont: Font
    private var image: String
    private var imageSize: Font
    private var isButtonHidden: Bool
    private var buttonTitle: String
    private var buttonImage: String
    private var onButtonPressed: (() -> Void)?
    
    init(title: String, titleFont: Font = AppFonts.title, subTitle: String = "", subTitleFont: Font = AppFonts.body, image: String = "", imageSize: Font = AppFonts.ExtraLargeTitle, isButtonHidden: Bool = true, buttonTitle: String = "", buttonImage: String = "", onButtonPressed: (() -> Void)? = nil) {
        self.title = title
        self.titleFont = titleFont
        self.subTitle = subTitle
        self.subTitleFont = subTitleFont
        self.image = image
        self.imageSize = imageSize
        self.isButtonHidden = isButtonHidden
        self.buttonTitle = buttonTitle
        self.buttonImage = buttonImage
        self.onButtonPressed = onButtonPressed
    }
    
    var body: some View {
        ContentUnavailableView {
            VStack(alignment: .center, spacing: AppSpacing.small) {
                if !self.image.isEmpty {
                    Image(systemName: image)
                        .font(imageSize)
                        .foregroundStyle(Utility.appTheme.textPrimaryColor)
                }
                Text(title)
                    .font(titleFont)
                    .foregroundStyle(Utility.appTheme.textPrimaryColor)

                if !self.subTitle.isEmpty {
                    Text(subTitle)
                        .font(subTitleFont)
                        .foregroundStyle(Utility.appTheme.textSecondayColor)
                }
                if !isButtonHidden {
                    Spacer()
                        .frame(height: AppSpacing.small)
                    Button {
                    onButtonPressed?()
                    } label: {
                        HStack {
                            Image(systemName: buttonImage)
                            Text(buttonTitle)
                        }
                    }
                    .font(AppFonts.heading)
                    .padding(.horizontal)
                    .buttonStyle(.borderedProminent)
                    .foregroundStyle(Utility.appTheme.appWhite)
                }
            }
        }
        .background(Utility.appTheme.backgroundColor)
    }
}

#Preview {
    VStack(spacing: 0) {
        EmptyContentView(title: "No Data available")

        EmptyContentView(title: "No Data available", subTitle: "Please click here for more information.")

        EmptyContentView(title: "No Data available", image: "exclamationmark.bubble")
        
        EmptyContentView(title: "No Data available", isButtonHidden: false, buttonTitle: "More Info", buttonImage: "checkmark")
        
        EmptyContentView(title: "No Data available", subTitle: "Please click here for more information.", image: "exclamationmark.bubble", isButtonHidden: false, buttonTitle: "More Info", buttonImage: "checkmark")
    }
}
