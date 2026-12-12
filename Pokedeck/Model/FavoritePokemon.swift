import Foundation
import SwiftData

@Model
class FavoritePokemon: Identifiable {
    var id: UUID
    var name: String
    var greeting: String
    var nickname: String
    var height: Double
    var weight: Double
    var imageUrl: String

    init(name: String, greeting: String, nickname: String, height: Double, weight: Double, imageUrl: String) {
        self.id = UUID()
        self.name = name
        self.greeting = greeting
        self.nickname = nickname
        self.height = height
        self.weight = weight
        self.imageUrl = imageUrl

    }
}

