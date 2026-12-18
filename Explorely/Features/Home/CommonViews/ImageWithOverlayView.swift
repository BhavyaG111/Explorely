//
//  ImageBackgroundWithOverlayView.swift
//  Explorely
//
//  Created by Bhavya on 18/12/26.
//

import SwiftUI

struct ImageWithOverlayView: View {
    
    private var imageURL: String?
    private var placeholderImage: String
    private var gardientColors: [Color]
    
    init(imageURL: String?, placeholderImage: String = "mountain.2", gardientColors: [Color] = [Color.clear , Utility.appTheme.appBlack.opacity(0.5)]) {
        self.imageURL = imageURL
        self.placeholderImage = placeholderImage
        self.gardientColors = gardientColors
    }
    
    var body: some View {
        viewImage
            .overlay {
                overlayView
            }
    }
    
    private var viewImage: some View {
        Group {
            if let imgURL = imageURL, let imageURL = URL(string: imgURL) {
                AsyncImage(url: imageURL) { img in
                    img
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    progressView
                }
            } else {
                viewPlaceHolderImage
            }
        }
    }
    
    private var progressView: some View {
        ProgressView()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Utility.appTheme.accentColor.opacity(0.7))
    }
    
    private var viewPlaceHolderImage: some View {
        Image(systemName: placeholderImage)
            .font(AppFonts.ExtraLargeTitle)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Utility.appTheme.accentColor.opacity(0.7))
    }
    
    private var overlayView: some View {
        LinearGradient(colors: gardientColors, startPoint: .top, endPoint: .bottom)
    }
}

#Preview {
    ImageWithOverlayView(imageURL: "https://images.unsplash.com/photo-1501785888041-af3ef285b470")
}
