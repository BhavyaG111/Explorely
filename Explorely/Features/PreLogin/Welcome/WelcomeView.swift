//
//  WelcomeView.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import SwiftUI

struct WelcomeView: View {
    
    // MARK: - PROPERTIES
    @State var viewModel: WelcomeViewModel
    @State var selectedPageIndex: Int = 0
    @State var offset: CGFloat = .zero
    @State var isNavigateToLogin: Bool = false
    @Environment(PreLoginNavCoordinator.self) private var navCoordinator
    
    // MARK: - INIT Function
    init(viewModel: WelcomeViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView {
                    VStack {
                        Text("Loading Destinations...")
                    }
                }
            } else {
                if (viewModel.errorMessge ?? "").isEmpty {
                    viewDestinationCard
                } else {
                    emptyContentView
                }
            }
        }
    }
}

// MARK: - CUSTOM VIEWS
extension WelcomeView {
    
    var emptyContentView: some View {
        ContentUnavailableView {
            VStack {
                Image(systemName: "photo.badge.exclamationmark.fill")
                    .font(AppFonts.largeTitle)
                Text("Failed to load Destinations.")
                    .font(AppFonts.title)
                    .foregroundStyle(Utility.appTheme.textPrimaryColor)
            }
        } description: {
            Text(viewModel.errorMessge ?? "")
                .font(AppFonts.body)
                .foregroundStyle(Utility.appTheme.textSecondayColor)
        } actions: {
            Button {
                //isNavigateToLogin.toggle()
                navigateToHome()
            } label: {
                Text("Go to sign in")
                    .padding(.horizontal)
                    .padding(.vertical, AppSpacing.small)
            }
            .buttonStyle(.borderedProminent)
        }
    }
    
    var viewDestinationCard: some View {
        TabView(selection: $selectedPageIndex) {
            ForEach(viewModel.arrDestinations.enumerated(), id: \.offset) { (index, destination) in
                destinationItemView(destination: destination)
                    .tag(index)
                    .background(Utility.appTheme.accentColor)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .indexViewStyle(.page(backgroundDisplayMode: .never))
        .ignoresSafeArea(.container, edges: .vertical)
        .overlay(alignment: .leading) {
            VStack {
                Spacer()
                HStack(alignment: .center) {
                    viewCustomIndicator
                    Spacer()
                    viewButtonSwipe
                }
                .padding()
            }
        }
    }
    
    var viewCustomIndicator : some View {
        CustomPageView(totalPages: viewModel.arrDestinations.count, selectedPageIndex: $selectedPageIndex)
    }
    
    struct destinationItemView: View {
        
        let destination : DestinationModel
        
        var body: some View {
            VStack {
                Spacer()
                Spacer()
                Spacer()
                Spacer()
                viewDestinationInfo
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
            .background {
                ZStack {
                    imageDestination
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea(.container, edges: .vertical)
                .overlay {
                    LinearGradient(
                        gradient: .init(colors: [Utility.appTheme.appBlack.opacity(0.1), Utility.appTheme.appBlack.opacity(0.8)]),
                        startPoint: .center,
                        endPoint: .bottom
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .ignoresSafeArea(.container, edges: .vertical)
                }
            }
        }
        
        var imageDestination: some View {
            Group {
                if let imageURL = URL(string: destination.imageURL ?? "") {
                    AsyncImage(url: imageURL) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                            .font(.largeTitle)
                    }
                } else {
                    placeholderImage
                }
            }
        }
        
        var placeholderImage: some View {
            Image(systemName: "photo")
                .font(.largeTitle)
                .containerRelativeFrame(.horizontal, alignment: .center)
                .containerRelativeFrame(.vertical, alignment: .center)
        }
        
        var viewDestinationInfo: some View {
            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                Text(destination.description ?? "")
                    .font(AppFonts.body)
                    .foregroundStyle(Utility.appTheme.appWhite)
                    .lineLimit(2)
                
                Text("\(destination.name), \(destination.country ?? "")")
                    .font(AppFonts.ExtraLargeTitle)
                    .foregroundStyle(Utility.appTheme.appWhite)
            }
            .padding()
        }
    }
    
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
                
                Circle()
                    .fill(.black.opacity(0.8))
                    .padding(8)
                    .offset(x: padding + offset)
                    .overlay(
                        Text("Go")
                            .font(.body).bold()
                            .foregroundStyle(Utility.appTheme.textHeadlineColor)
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
        .frame(width: 150, height: 80)
    }
    
    func handleDragEnded(progress: CGFloat, maxDrag: CGFloat) {
        if progress >= 0.8 {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                offset = maxDrag
            }
            offset = 0
            isNavigateToLogin.toggle()
            navigateToHome()
        } else {
            // Snap back if released early
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                offset = 0
            }
        }
    }
    
    func navigateToHome() {
        navCoordinator.pushVC(.login)
    }
}

#Preview {
    //    WelcomeView(viewModel: WelcomeViewModel(repository: DestinationRepository()))
    //        .environment(NavigationCoordinator())
    PreLoginNavCoordinatorView()
    
}
