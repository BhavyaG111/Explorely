//
//  WebPageView.swift
//  Explorely
//
//  Created by Bhavya on 05/12/26.
//

import SwiftUI
import WebKit

struct WebPageView: View {
    
    // MARK: - PROPERTIES
    @State private(set) var viewModel: WebPageViewModel
    @State private var page = WebPage()

    // MARK: - INIT Function
    init(viewModel: WebPageViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: - BODY
    var body: some View {
        WebView(page)
            .background(Utility.appTheme.backgroundColor)
            .onAppear {
                let url = URL(string: viewModel.pageType.url)
                page.load(url)
                
            }
            .overlay{
                if page.isLoading {
                    CustomProgressView()
                }
            }
            .navigationTitle(viewModel.pageType.title)
    }
}

#Preview {
    WebPageView(viewModel: WebPageViewModel(pageType: .privacy))
}
