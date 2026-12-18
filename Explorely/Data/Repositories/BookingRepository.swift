//
//  BookingRepository.swift
//  Explorely
//
//  Created by Bhavya on 14/12/26.
//

import Foundation
import Supabase

protocol ProtocolBookingRepository {
    
    func createBooking(bookingModel: BookingModel) async throws -> BookingModel
    func bookingList() async throws -> [BookingModel]
}

struct BookingRepository: ProtocolBookingRepository {
    
    private var client: SupabaseClient
    
    init(client: SupabaseClient = SupabaseDBManager.shared.client) {
        self.client = client
    }
    
    func createBooking(bookingModel: BookingModel) async throws -> BookingModel {
        let params = bookingModel.getBookingParams()
        let response = try await client
            .rpc( EndPoint.createBooking.rawValue, params: params)
            .execute()
        let json = String(data: response.data, encoding: .utf8) ?? "No response"
        let model = try JSONDecoder().decode(BookingModel.self, from: response.data)
        print("Booking RPC response:", json)
        return model
    }
    
    func bookingList() async throws -> [BookingModel] {
        let response = try await client.from(EndPoint.bookings.rawValue)
            .select("""
                id,
                user_id,
                destination_id,
                booking_reference,
                departure_date,
                return_date,
                travellers,
                full_name,
                email,
                phone,
                price_per_person,
                subtotal,
                special_requests,
                taxes_and_fees,
                total_price,
                currency,
                status,
                created_at,
                destination:destinations(
                    id,
                    name,
                    country,
                    ratings,
                    image_url
                )
            """)
            .order("created_at", ascending: false)
            .execute()
        
        let model = try JSONDecoder().decode([BookingModel].self, from: response.data)
        return model
    }
}
