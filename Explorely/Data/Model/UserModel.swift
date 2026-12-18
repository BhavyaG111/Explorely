//
//  UserModel.swift
//  Explorely
//
//  Created by Bhavya on 03/12/26.
//

import Foundation

struct UserModel: Codable, Hashable {
    
    static var currentUser: UserModel {
        get {
            getFromUserDefaults()
        } set {
            setDataToUserDefaults(model: newValue)
        }
    }
    
    var id: UUID = UUID()
    var name: String
    var email: String
    var profilePic: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case email = "email"
        case profilePic = "avatar_url"
    }
    
    init() {
        self.id = UUID()
        self.name = "Unknown user"
        self.email = "Unknown email"
        self.profilePic = ""
    }
    
    init(id: UUID, name: String, email: String, profilePic: String? = nil) {
        self.id = id
        self.name = name
        self.email = email
        self.profilePic = profilePic
    }
    
    static var sampleUser : UserModel {
        return UserModel(id: UUID(), name: "Jack Balck", email: "bb@yopmail.com", profilePic: "https://picsum.photos/id/237/200/300")
    }
    
    private static func getFromUserDefaults() -> UserModel {
        guard let data = UserDefaults.standard.data(forKey: "Explorely_UserData"), let user = try? JSONDecoder().decode(UserModel.self, from: data) else { return UserModel() }
        return user
    }
    
    private static func setDataToUserDefaults(model: UserModel) {
        if let data = try? JSONEncoder().encode(model) {
            UserDefaults.standard.set(data, forKey: "Explorely_UserData")
        }
    }
}

struct UpdateProfileModel: Encodable {
    let avatar_url: String
}
