//
//  DestinationDetailsView.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import SwiftUI

struct DestinationDetailsView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: DestinationDetailsViewModel
    @State var offset: CGFloat = .zero
    @Environment(HomeNavigtionCoordinator.self) private var coordinator
    @Environment(FavoriteDestinationStore.self) private var favoriteDestinationStore
    
    // MARK: - INIT Function
    init(viewModel: DestinationDetailsViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        detailsContainerView
            .background(Utility.appTheme.accentColor.opacity(0.7))
            .navigationTitle("Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    buttonFavorite
                }
            }
            .onAppear {
                viewModel.destination.isFav = favoriteDestinationStore.isFavDestination(destinationId: viewModel.destination.id)
                withAnimation(.spring(duration: 0.6).delay(0.5)) {
                    viewModel.isSheetPresented = true
                }
            }
    }
    
    var detailsContainerView: some View {
        ZStack(alignment: .bottom) {
            if viewModel.isSheetPresented {
                VStack {
                    Spacer()
                    destinationDetailsCard
                }
                .transition(.push(from: .bottom))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            ImageWithOverlayView(imageURL: viewModel.destination.imageURL)
                .ignoresSafeArea()
        )
    }
    
    var destinationDetailsCard: some View {
        VStack(alignment: .leading, spacing: AppSpacing.large) {
            featuresView
            destinationInfoView
            if !((viewModel.destination.displayActivities ?? []).isEmpty) || !((viewModel.destination.displayVisitTime ?? []).isEmpty) {
                otherFeaturesView
            }
            descriptionView
            bookButton
        }
        .padding(AppSpacing.medium)
        .background(
            Utility.appTheme.appBlack.opacity(0.4)
                .glassEffect(.clear, in: .rect(cornerRadius: AppSpacing.cardCornerRadius))
        )
        .clipShape(.rect(cornerRadius: AppSpacing.cardCornerRadius))
        .padding(.horizontal)
    }
    
    var featuresView: some View {
        HStack {
            mapView
            Spacer()
            ratingView
            view3D
        }
    }
    
    var destinationInfoView: some View {
        HStack(alignment: .center) {
            nameLocationView
            Spacer()
            priceView
        }
    }
    
    var otherFeaturesView: some View {
        VStack {
            activitiesView
            bestSeasonView
        }
    }
    
    var ratingView: some View {
        GlassEffectInfoView(image: .init(systemName: "star"), text: viewModel.destination.displayRatings)
    }
    
    var mapView: some View {
        GlassEffectInfoView(image: .init(systemName: "map"), text: "")
    }
    
    var view3D: some View {
        GlassEffectInfoView(image: .init(systemName: "scale.3d"), text: "3D View")
    }
    
    var nameLocationView: some View {
        VStack(alignment: .leading) {
            Text(viewModel.destination.name)
                .font(AppFonts.body)
            
            Text(viewModel.destination.country ?? "")
                .font(AppFonts.title)
        }
        .foregroundStyle(Utility.appTheme.appWhite)
    }
    
    var priceView: some View {
        Text (
            "\(Text(viewModel.destination.price ?? 0, format: .currency(code: "USD").precision(.fractionLength(0...2))).font(AppFonts.title))\(Text("/").font(.largeTitle)) \(Text(viewModel.destination.displayPerPersonPrice).font(AppFonts.body))"
        )
        .foregroundStyle(Utility.appTheme.appWhite)
    }
    
    var descriptionView: some View {
        ScrollView {
            Text (viewModel.destination.description ?? "")
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .scrollBounceBehavior(.basedOnSize)
        .foregroundStyle(Utility.appTheme.appWhite)
        .font(AppFonts.body)
        .frame(maxHeight: 5 * 12)
    }
    
    var activitiesView: some View {
        VStack {
            FlowLayout() {
                ForEach(viewModel.destination.displayActivities ?? []) { activity in
                    GlassEffectInfoView(image: nil, text: activity.name)
                }
            }
        }
    }
    
    var bestSeasonView: some View {
        VStack {
            FlowLayout() {
                ForEach(viewModel.destination.displayVisitTime ?? []) { time in
                    GlassEffectInfoView(image: nil, text: time.name)
                }
            }
        }
    }
    
    var bookButton: some View {
        viewButtonSwipe
    }
    
    //  Need improvement
    var viewButtonSwipe: some View {
        GeometryReader { geometry in
            let padding: CGFloat = 0
            let thumbSize: CGFloat = 100 - (padding * 2)
            let maxDrag = geometry.size.width - thumbSize + 20
            let progress = maxDrag > 0 ? min(max(offset / maxDrag, 0), 1) : 0
            
            ZStack(alignment: .leading) {
                Capsule()
                HStack(spacing: 2) {
                    ForEach(0..<3) { index in
                        Image(systemName: "chevron.forward")
                            .foregroundStyle(index == 2 ? .black : .gray.opacity(0.5))
                    }
                }
                .offset(x: geometry.size.width - 60)
                HStack {
                    Text("Booking")
                        .font(AppFonts.heading)
                        .foregroundStyle(Utility.appTheme.appBlack)
                }
                .frame(maxWidth: .infinity)
                Circle()
                    .fill(.black.opacity(0.8))
                    .padding(8)
                    .offset(x: padding + offset)
                    .overlay(
                        Image(systemName: "arrow.forward")
                            .font(.body).bold()
                            .foregroundStyle(Utility.appTheme.appWhite)
                            .offset(x: padding + offset)
                    )
                    .gesture(
                        DragGesture()
                            .onChanged({ gesture in
                                offset = min(max(0, gesture.translation.width), maxDrag)
                                
                            })
                        
                            .onEnded({ gesture in
                                // Trigger unlock if dragged past 80%
                                handleDragEnded(progress: progress, maxDrag: maxDrag)
                            })
                    )
                
            }
            .foregroundStyle(.white)
        }
        .frame(height: 80)
    }
    
    var buttonFavorite: some View {
        let isFav = (viewModel.destination.isFav ?? false)
        return Button {
            viewModel.destination.isFav?.toggle()
            addRemoveToFav()
        } label: {
            Image(systemName: isFav ? "heart.fill": "heart")
                .font(AppFonts.body)
        }
        .foregroundStyle(isFav ? .red : Utility.appTheme.appBlack)
    }
}

// MARK: - CUSTOM FUNCTIONS
extension DestinationDetailsView {
    
    func handleDragEnded(progress: CGFloat, maxDrag: CGFloat) {
        if progress >= 0.8 {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                offset = maxDrag
            }
            offset = 0
            viewModel.isSheetPresented = false
            navigateToBooking()
        } else {
            // Snap back if released early
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                offset = 0
            }
        }
    }
    
    func addRemoveToFav() {
        favoriteDestinationStore.addRemoveFromFav(destination: viewModel.destination)
    }
    
    func navigateToBooking() {
        viewModel.isNavigateToBooking = true
        coordinator.pushVC(.booking(destination: viewModel.destination))
    }
}

#Preview {
    
    DestinationDetailsView(viewModel: DestinationDetailsViewModel(destination: DestinationModel.sampleDestination))
        .environment(HomeNavigtionCoordinator())
        .environment(FavoriteDestinationStore(repository: FavoriteRepository()))
}
