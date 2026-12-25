//
//  DestinationCardView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI

struct DestinationCardView: View {
    
    @Binding var destination: DestinationModel
    var isRatingHidden: Bool = false
    var is3DViewHidden: Bool = true
    var isMapHidden: Bool = false
    var isFavHidden: Bool = false
    var isPriceDetailsHidden: Bool = false
    var aspectRatio: CGFloat? = 9 / 9
    var onFavTapped: (() -> Void)?
    
    init(destination: Binding<DestinationModel>, isRatingHidden: Bool = false, is3DViewHidden: Bool = true, isMapHidden: Bool = false, isPriceDetailsHidden: Bool = false, isFavHidden: Bool = false, aspectRatio: CGFloat? = 9 / 9, onFavTapped: (() -> Void)? = nil) {
        self.aspectRatio = aspectRatio
        _destination = destination
        self.isRatingHidden = isRatingHidden
        self.is3DViewHidden = is3DViewHidden
        self.isMapHidden = isMapHidden
        self.isFavHidden = isFavHidden
        self.isPriceDetailsHidden = isPriceDetailsHidden
        self.onFavTapped = onFavTapped
    }
    
    var body: some View {
        ZStack(alignment: .leading) {
            imageDestination
            overlayView
            destionationFeaturesView
        }
        .aspectRatio(aspectRatio, contentMode: .fit) // Height is always the ratio of the width
        .clipShape(.rect(cornerRadius: 20))
        .background(Utility.appTheme.backgroundColor)
    }
    
    var imageDestination: some View {
        Group {
            if let imageURL = URL(string: destination.imageURL ?? "") {
                AsyncImage(url: imageURL) { image in
                    image
                        .resizable()
                        .aspectRatio(aspectRatio, contentMode: .fit) // Height is always aspectRatio of the width
                        .scaledToFill()
                        .clipped()
                } placeholder: {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Utility.appTheme.accentColor.opacity(0.7))
                }
            } else {
                placeholderImageView
            }
        }
    }
    
    var placeholderImageView: some View {
        Image(systemName: "mountain.2")
            .font(AppFonts.ExtraLargeTitle)
            .foregroundStyle(Utility.appTheme.accentColor)
            .frame(maxWidth: .infinity)
    }
    
    var overlayView: some View {
        LinearGradient(colors: [Color.clear , Utility.appTheme.appBlack.opacity(0.5)], startPoint: .top, endPoint: .bottom)
    }
    
    var destionationFeaturesView: some View {
        VStack(alignment: .leading) {
            ratingsMapInfoView
            Spacer()
            destinationInfoView
        }
    }
    
    var ratingsMapInfoView: some View {
        ViewThatFits {
            // Layout Option 1
            HStack(alignment: .center) {
                if !isMapHidden {
                    mapView
                    Spacer()
                }
                HStack(alignment: .center) {
                    if !isRatingHidden { ratingView }
                    if !is3DViewHidden { view3D }
                    if !isFavHidden { viewFav }
                }
            }
            .padding(AppSpacing.medium)
            
            // Layout Option 2
            VStack(alignment: .leading) {
                HStack(alignment: .center) {
                    if !isMapHidden { mapView }
                    if !isRatingHidden { ratingView }
                    if !isFavHidden { viewFav }
                }
                if !is3DViewHidden { view3D }
            }
            .padding(AppSpacing.medium)
        }
    }
    
    var ratingView: some View {
        GlassEffectInfoView(image: .init(systemName: "star"), text: destination.displayRatings)
    }
    
    var mapView: some View {
        GlassEffectInfoView(image: .init(systemName: "map"), text: "")
    }
    
    var view3D: some View {
        GlassEffectInfoView(image: .init(systemName: "scale.3d"), text: "3D View")
    }
    
    var viewFav: some View {
        let isFav = (destination.isFav ?? false)
        return GlassEffectInfoView(image: .init(systemName: isFav ? "heart.fill": "heart"), imageColor: isFav ? .red : Utility.appTheme.appWhite, text: "", onTap: {
            destination.isFav = !(destination.isFav ?? false)
            onFavTapped?()
        })
    }
    
    var destinationInfoView: some View {
        HStack(alignment: .center) {
            nameLocationView
            Spacer(minLength: 4)
            if !isPriceDetailsHidden { priceView }
        }
        .padding(AppSpacing.medium)
    }
    
    var nameLocationView: some View {
        VStack(alignment: .leading) {
            Text(destination.name)
                .font(AppFonts.body)
            
            Text(destination.country ?? "")
                .font(AppFonts.title)
        }
        .foregroundStyle(Utility.appTheme.appWhite)
    }
    
    var priceView: some View {
        Text (
            "\(Text(destination.price ?? 0, format: .currency(code: "USD").precision(.fractionLength(0...2))).font(AppFonts.title))\(Text("/").font(.largeTitle)) \(Text(destination.displayPerPersonPrice).font(AppFonts.body))"
        )
        .foregroundStyle(Utility.appTheme.appWhite)
    }
}

#Preview {
    DestinationCardView(destination: .constant(DestinationModel.sampleDestination), onFavTapped: { })
}
