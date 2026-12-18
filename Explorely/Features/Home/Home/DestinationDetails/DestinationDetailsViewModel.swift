//
//  DestinationDetailsViewModel.swift
//  Explorely
//
//  Created by Bhavya on 04/12/26.
//

import Foundation
@Observable class DestinationDetailsViewModel {
 
    // MARK: - PROPERTIES
    var alertInfo: (type: AlertType, msg: String) = (type: .info, msg: "")
    var isAlertPresented: Bool = false
    var isLoading: Bool = false
    var destination: DestinationModel
    var isSheetPresented: Bool = false
    var isNavigateToBooking: Bool = false
    var topCoordinate : CGFloat = .zero

    // MARK: - INIT Function
    init(destination: DestinationModel? = nil) {
        self.destination = destination ?? DestinationModel.sampleDestination
    }
}

// MARK: - CUSTOM FUNCTIONS
extension DestinationDetailsViewModel {

}

// MARK: - API FUNCTIONS
extension DestinationDetailsViewModel {
    
}
