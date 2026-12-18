//
//  AuthRepository.swift
//  Explorely
//
//  Created by Bhavya on 03/12/26.
//

import Foundation
import Supabase

enum AuthRepositoryError: LocalizedError {
    
    case sessionNotCreated

    var errorDescription: String? {
        switch self {
        case .sessionNotCreated:
            return "Account created, but no active session was returned."
        }
    }
}

final class AuthRepository {
    
    private let client: SupabaseClient
    
    init(client: SupabaseClient = SupabaseDBManager.shared.client) {
        self.client = SupabaseDBManager.shared.client
    }
    
    func signup(name: String, email: String, password: String) async throws -> UserModel {
        let response = try await client.auth.signUp(email: email, password: password, data: ["name": .string(name)])
        print("\(#function) Response" , response)
        guard let session = response.session else { throw AuthRepositoryError.sessionNotCreated }
        let userModel = UserModel(id: response.user.id, name: (response.user.userMetadata["name"]?.value as? String) ?? "", email: response.user.email ?? "")
        return userModel
    }
    
    func login(email: String, password: String) async throws -> UserModel {
        let response = try await client.auth.signIn(email: email, password: password)
        print("\(#function) Response" , response)
        let userModel = UserModel(id: response.user.id, name: (response.user.userMetadata["name"]?.value as? String) ?? "", email: response.user.email ?? "")
        return userModel
    }
    
    func logout() async throws {
        try await client.auth.signOut()
    }
    
    func forgotPassword(email: String) async throws {
        try await client.auth.resetPasswordForEmail(email)
    }
    
    func getCurrentUserId() async throws -> UUID {
        let session = try await client.auth.session
        return session.user.id
    }
    
    func isUserLoggedIn() async -> Bool {
        do {
            _ = try await client.auth.session
            return true
        } catch {
            return false
        }
    }
    
    func authStatuChanges() async -> AsyncStream<(event: AuthChangeEvent, session: Session?)> {
        return client.auth.authStateChanges
    }
}
