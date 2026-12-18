//
//  SwiftUIView.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import SwiftUI

struct DestinationHorizontalCardView: View {
    
    @Binding var destination: DestinationModel
    
    var body: some View {
        HStack {
            imageDesination
            destinationDetails
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.trailing, AppSpacing.xSmall)
        }
        .frame(maxWidth: .infinity)
        .background(Utility.appTheme.backgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
        .shadow(radius: 4)
    }
    
    var imageDesination: some View {
        Group {
            ImageWithOverlayView(imageURL: destination.imageURL, gardientColors: [])
        }
        .containerRelativeFrame(.horizontal) { length, _ in
            return length * 0.4
        }
        .containerRelativeFrame(.vertical) { length, _ in
            return length * 0.2
        }
        .clipped()
    }
    
    var destinationDetails: some View {
        
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(destination.name)
                .lineLimit(3)
                .font(AppFonts.title)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
            
            Text(destination.country ?? "")
                .font(AppFonts.body)
                .lineLimit(2)
                .foregroundStyle(Utility.appTheme.textSecondayColor)
            
            ratingView
        }
    }
    
    var ratingView: some View {
        HStack(spacing: AppSpacing.xxSmall) {
            Image(systemName: "star.fill")
                .foregroundStyle(.yellow)
            Text((destination.ratings ?? 0), format: .number.precision(.fractionLength(0...1)))
                .font(AppFonts.body)
                .foregroundStyle(Utility.appTheme.textPrimaryColor)
        }
        .bold()
    }
}

#Preview {
    DestinationHorizontalCardView(destination: .constant(DestinationModel.sampleDestination))
}
