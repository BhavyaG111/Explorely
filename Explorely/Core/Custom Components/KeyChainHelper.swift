//
//  KeyChainHelper.swift
//  Explorely
//
//  Created by Bhavya on 09/12/26.
//

import Foundation
import Security

struct KeyChainHelper {
    
    static func store(_ bytes: Data, key: String, app: String = "explorly.com") {
        let attrs: [CFString: Any] = [kSecClass: kSecClassGenericPassword, kSecAttrService: app, kSecAttrAccount: key, kSecValueData: bytes]
           SecItemDelete(attrs as CFDictionary)
           SecItemAdd(attrs as CFDictionary, nil)
        
    }
    
    static func fetch(key: String, app: String = "explorly.com") -> Data? {
        let lookup: [CFString: Any] = [kSecClass: kSecClassGenericPassword, kSecAttrService: app, kSecAttrAccount: key, kSecReturnData: true, kSecMatchLimit: kSecMatchLimitOne]
        var out: AnyObject?
        return SecItemCopyMatching(lookup as CFDictionary, &out) == errSecSuccess ? out as? Data : nil
    }
}
