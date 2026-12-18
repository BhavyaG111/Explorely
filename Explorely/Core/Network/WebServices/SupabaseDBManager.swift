//
//  SupabaseDBManager.swift
//  Explorely
//
//  Created by Bhavya on 03/12/26.
//

import Foundation
import Supabase

final class SupabaseDBManager {
    
    static let shared = SupabaseDBManager()
    
    let client: SupabaseClient
    
    private init() {
        guard let url = URL(string: Utility.dbProjectURL) else {
            fatalError("Unable to connect to supabase DB: Invalid URL")
        }
        
        client = SupabaseClient(supabaseURL: url, supabaseKey: Utility.dbAPIKey)
    }
    
    
}
