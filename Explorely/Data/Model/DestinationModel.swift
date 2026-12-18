//
//  DestinationModel.swift
//  Explorely
//
//  Created by Bhavya on 01/12/26.
//

import Foundation

struct DestinationModel: Codable, Identifiable, Hashable {
    
    var id: UUID = UUID()
    let name: String
    let country: String?
    let description: String?
    let imageURL: String?
    let price: Double?
    let person: Int?
    let ratings: Double?
    var coordinates: [Double]?
    var isFav: Bool? = false
    
    let category: DestinationCategory?
    let activities: [UUID]?
    let bestSeasons: [UUID]?
    
    let isFeatured: Bool?
    
    // For display
    var displayActivities: [FilterDataModel]? = []
    var displayVisitTime: [FilterDataModel]? = []
    
    var displayPerPersonPrice: String {
        let personCount = (person ?? 0)
        let strPersonCount = personCount > 1 ? "\(personCount) Person" : "Person"
        return strPersonCount
    }
    
    var displayRatings: String {
        let rating = (ratings ?? 0)
        if rating <= 0 { return "" }
        let strPersonCount = String(rating.formatted(.number.precision(.fractionLength(0...1))))
        return strPersonCount
    }
    
    var perPersonPrice: Double {
        return (price ?? 1) / Double(person ?? 1)
    }
    
    enum CodingKeys: String, CodingKey {
        case category = "category"
        case coordinates = "coordinates"
        case country = "country"
        case description = "description"
        case id = "id"
        case imageURL = "image_url"
        case isFeatured = "is_featured"
        case name = "name"
        case person = "person"
        case price = "price"
        case ratings = "ratings"
        case activities = "activities"
        case bestSeasons = "best_seasons"
    }
    
    init(id: UUID = UUID(), name: String, country: String, description: String, imageURL: String?, price: Double? = nil, person: Int? = nil, ratings: Double? = nil, coordinates: [Double]? = [], isFav: Bool? = false, category: DestinationCategory? = nil, isFeatured: Bool = false, activities: [UUID] = [], bestSeasons: [UUID] = [], displayActivities: [FilterDataModel] = [], displayVisitTime: [FilterDataModel] = []) {
        self.id = id
        self.name = name
        self.country = country
        self.description = description
        self.imageURL = imageURL
        self.price = price
        self.person = person
        self.ratings = ratings
        self.coordinates = coordinates
        self.isFav = isFav
        self.category = category
        self.isFeatured = isFeatured
        self.activities = activities
        self.bestSeasons = bestSeasons
        self.displayActivities = displayActivities
        self.displayVisitTime = displayVisitTime
    }
    
    static var sampleDestination: DestinationModel {
        
        return DestinationModel(
            name: "Banff National Park",
            country: "Canada",
            description: "Explore beautiful mountains and turquoise lakes.",
            
            //           description: "Explore beautiful mountains and turquoise lakes. Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset's Body Type sheets. It has survived not only many decades, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised thanks to these sheets and more recently with desktop publishing software like Aldus PageMaker and Microsoft Word including versions of Lorem Ipsum.Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset's Body Type sheets. It has survived not only many decades, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised thanks to these sheets and more recently with desktop publishing software like Aldus PageMaker and Microsoft Word including versions of Lorem Ipsum.",
            //           imageURL: "https://fastly.picsum.photos/id/16/2500/1667.jpg?hmac=uAkZwYc5phCRNFTrV_prJ_0rP0EdwJaZ4ctje2bY7aE",
            imageURL: "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
            price: 500,
            person: 2,
            ratings: 4,
            coordinates: [51.496983325843864, -115.92794354722189]
//            displayActivities: [FilterDataModel(id: UUID(), name: "Hiking"), FilterDataModel(id: UUID(), name: "Swimming")],
//            displayVisitTime: [FilterDataModel(id: UUID(), name: "Autumn"), FilterDataModel(id: UUID(), name: "Winter")]
            
        )
    }
    
    static var arrSampleDestination: [DestinationModel] {
        let array = [sampleDestination, sampleDestination, sampleDestination, sampleDestination]
        return array
    }
    
}

struct DestinationCategory: Codable, Identifiable, Hashable {
    
    var id: UUID = UUID()
    let name: String
    let description: String?
    var isSelected: Bool? = false
    
    init(id: UUID = UUID(), name: String, description: String?) {
        self.id = id
        self.name = name
        self.description = description
    }
    
    static var allCategory: DestinationCategory {
        DestinationCategory(name: "All", description: "")
    }
}

extension DestinationModel {
    
}


struct DestinationActivityDTO: Codable, Identifiable, Hashable {
    var id  = UUID()
    let activity: FilterDataModel
}

struct DestinationSeasonDTO: Codable, Identifiable, Hashable {
    var id  = UUID()
    let season: FilterDataModel
}
