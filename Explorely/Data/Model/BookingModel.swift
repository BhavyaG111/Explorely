//
//  File.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import Foundation


struct BookingModel: Codable, Identifiable, Hashable {
    
    var id: UUID
    var userId: UUID
    var destinationId: UUID
    var bookingReference: String
    var departureDate: String
    var returnDate: String
    var travellers: Int
    var fullName: String
    var email: String
    var phone: String
    var specialRequests: String
    var pricePerPerson: Double
    var subtotal: Double
    var taxesFees: Double
    var totalPrice: Double
    var currency: String
    var status: String
    var createdAt: String
    var destination: DestinationModel?
    
    var displayTripDatesDuration: String {
        let startDate = departureDate.toDate(format: .yyyyHyphenMMHyphendd).formatted(date: .abbreviated, time: .omitted)
        if departureDate == returnDate {
            return "\(startDate)"
        } else {
            let endDate = returnDate.toDate(format: .yyyyHyphenMMHyphendd).formatted(date: .abbreviated, time: .omitted)

            return "\(startDate) - \(endDate)"
        }
    }
    
    var displayTripDays: String {
        let startDate = departureDate.toDate(format: .yyyyHyphenMMHyphendd)
        let endDate = returnDate.toDate(format: .yyyyHyphenMMHyphendd)
        let days = Date().calendarDaysBetween(start: startDate, end: endDate)
        let postfix = days <= 1 ? "day" : "days"
        return "\(days) \(postfix)"
    }
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case userId = "user_id"
        case destinationId = "destination_id"
        case bookingReference = "booking_reference"
        case departureDate = "departure_date"
        case returnDate = "return_date"
        case travellers
        case fullName = "full_name"
        case email
        case phone
        case specialRequests = "special_requests"
        case pricePerPerson = "price_per_person"
        case subtotal
        case taxesFees = "taxes_and_fees"
        case totalPrice = "total_price"
        case currency
        case status
        case createdAt = "created_at"
        case destination = "destination"
    }
    
    init() {
        self.id = UUID()
        self.userId = UserModel.currentUser.id
        self.destinationId = UUID()
        self.bookingReference = ""
        self.departureDate = Date().toDateString(with: .yyyyHyphenMMHyphendd)
        self.returnDate = Date().toDateString(with: .yyyyHyphenMMHyphendd)
        self.travellers = 1
        self.fullName = UserModel.currentUser.name
        self.email = UserModel.currentUser.email
        self.phone = ""
        self.specialRequests = ""
        self.pricePerPerson = 0
        self.subtotal = 0
        self.taxesFees = 0
        self.totalPrice = 0
        self.currency = "USD"
        self.status = ""
        self.createdAt = ""
    }
    
    init(id: UUID, userId: UUID, destinationId: UUID, bookingReference: String, departureDate: String, returnDate: String, travellers: Int, fullName: String, email: String, phone: String, specialRequests: String, pricePerPerson: Double, subtotal: Double, taxesFees: Double, totalPrice: Double, currency: String, status: String, createdAt: String) {
        self.id = id
        self.userId = userId
        self.destinationId = destinationId
        self.bookingReference = bookingReference
        self.departureDate = departureDate
        self.returnDate = returnDate
        self.travellers = travellers
        self.fullName = fullName
        self.email = email
        self.phone = phone
        self.specialRequests = specialRequests
        self.pricePerPerson = pricePerPerson
        self.subtotal = subtotal
        self.taxesFees = taxesFees
        self.totalPrice = totalPrice
        self.currency = currency
        self.status = status
        self.createdAt = createdAt
    }
    
    func getBookingParams() -> CreateBookingParams {
        return CreateBookingParams(p_destination_id: self.destinationId, p_departure_date: self.departureDate, p_return_date: self.returnDate, p_travellers: self.travellers, p_price_per_person: self.pricePerPerson, p_taxes_and_fees: self.taxesFees, p_full_name: self.fullName, p_email: self.email, p_phone: self.phone, p_special_requests: self.specialRequests)
    }
}


struct CreateBookingParams: Encodable {
    let p_destination_id: UUID
    let p_departure_date: String
    let p_return_date: String
    let p_travellers: Int
    let p_price_per_person: Double
    let p_taxes_and_fees: Double
    let p_full_name: String
    let p_email: String
    let p_phone: String?
    let p_special_requests: String?
}
