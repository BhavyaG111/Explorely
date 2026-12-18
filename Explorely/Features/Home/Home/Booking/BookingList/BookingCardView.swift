//
//  BookingCardView.swift
//  Explorely
//
//  Created by Bhavya on 16/12/26.
//

import SwiftUI

struct BookingCardView: View {
    
    var booking: BookingModel
    
    init(booking: BookingModel) {
        self.booking = booking
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            imageDestination
            HStack {
                Text("\(booking.destination?.name ?? "")")
                Spacer(minLength: AppSpacing.medium)
                Text(booking.totalPrice, format: .currency(code: "USD").precision(.fractionLength(0...2)))
            }
            .font(AppFonts.heading)
            bookingDatesView
            trevellerView
        }
        .foregroundStyle(Utility.appTheme.textPrimaryColor)
        .frame(maxWidth: .infinity)
    }
    
    var imageDestination: some View {
        Group {
            ImageWithOverlayView(imageURL: booking.destination?.imageURL)
        }
        .frame(maxWidth: .infinity)
        .containerRelativeFrame(.vertical) { length, _ in
            length * 0.65
        }
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
    }
    
    var bookingDatesView: some View {
        HStack(alignment: .firstTextBaseline) {
            Image(systemName: "calendar")
                .foregroundStyle(Utility.appTheme.textSecondayColor)
            Text(booking.displayTripDatesDuration)
        }
    }
    
    var trevellerView: some View {
        HStack(alignment: .firstTextBaseline) {
            Image(systemName: "person.fill")
                .foregroundStyle(Utility.appTheme.textSecondayColor)
            let travellers = booking.travellers > 1 ? "Travellers" : "Traveller"
            Text("\(booking.travellers) \(travellers)")
        }
    }
}

#Preview {
    BookingCardView(booking: BookingModel())
}
