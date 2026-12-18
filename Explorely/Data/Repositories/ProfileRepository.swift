//
//  ProfileRepository.swift
//  Explorely
//
//  Created by Bhavya on 09/12/26.
//

import Foundation
import Supabase

protocol ProtocolProfileRepository {
    
    func fetchUserProfile() async throws -> UserModel
    func uploadProfilePhoto(imageData: Data) async throws -> String
}

struct ProfileRepository: ProtocolProfileRepository {
    
    private let client: SupabaseClient
    
    init(client: SupabaseClient = SupabaseDBManager.shared.client) {
        self.client = client
    }
    
    func fetchUserProfile() async throws -> UserModel {
        let session =  try await client.auth.session
        let response =  try await client.from(EndPoint.profiles.rawValue).select().eq("id", value: session.user.id).single().execute()
        let model = try JSONDecoder().decode(UserModel.self, from: response.data)
        return model
    }
    
    func updateUserProfle(name: String) async throws {
        let session =  try await client.auth.session
        try await client.from(EndPoint.profiles.rawValue).update(["name": name]).eq("id", value: session.user.id).execute()
    }
    
    func uploadProfilePhoto(imageData: Data) async throws -> String {
        guard let userId = try await client.auth.session.user.id as UUID? else {
            throw AuthRepositoryError.sessionNotCreated
        }
        let filePath = "\(userId.uuidString.lowercased())/avatar.jpg"

        // Upload image to Supabase Storage
        try await client.storage
            .from("avatars")
            .upload(
                filePath,
                data: imageData,
                options: FileOptions(
                    contentType: "image/jpeg",
                    upsert: true
                )
            )

        // Get public URL
        let imageURL = try client.storage.from(EndPoint.uploadProfileImage.rawValue).getPublicURL(path: filePath)
        // Update user's profile
        let params = UpdateProfileModel(avatar_url: imageURL.absoluteString)
        try await client
            .from(EndPoint.profiles.rawValue)
            .update(params)
            .eq("id", value: userId)
            .execute()
        return imageURL.absoluteString
    }
}
