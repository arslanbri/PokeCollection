import Testing
import SwiftUI
import SwiftData

@testable import Pokedeck

@MainActor
struct PokedeckTests {

    let modelContainer: ModelContainer
    var context: ModelContext { modelContainer.mainContext }

    init() throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        modelContainer = try ModelContainer(for: FavoritePokemon.self, configurations: config) }
    }
extension PokedeckTests {

    @Test
    func testAddingPokemonToFavorites() throws {
        let newPokemon = FavoritePokemon(
            name: "Charmander",
            greeting: "Hello!",
            nickname: "Char",
            height: 0.6,
            weight: 8.5,
            imageUrl: "https://example.com/charmander.png"
        )
        context.insert(newPokemon)
        try context.save()
        let fetchDescriptor = FetchDescriptor<FavoritePokemon>()
        let fetchedPokemons = try context.fetch(fetchDescriptor)
        #expect(fetchedPokemons.contains(where: { $0.name == "Charmander" }))
        #expect(fetchedPokemons.count == 1)
    }

    @Test
    func testRemovingPokemonFromFavorites() throws {
        let existingPokemon = FavoritePokemon(
            name: "Bulbasaur",
            greeting: "Hi!",
            nickname: "Bulba",
            height: 0.7,
            weight: 6.9,
            imageUrl: "https://example.com/bulbasaur.png"
        )
        context.insert(existingPokemon)
        try context.save()
        context.delete(existingPokemon)
        try context.save()
        let fetchDescriptor = FetchDescriptor<FavoritePokemon>()
        let fetchedPokemons = try context.fetch(fetchDescriptor)
        #expect(!fetchedPokemons.contains(where: { $0.name == "Bulbasaur" }))
        #expect(fetchedPokemons.count == 0)
    }

    @Test
    func testUpdatingPokemonList() throws {
        let initialPokemon = FavoritePokemon(
            name: "Squirtle",
            greeting: "Splash!",
            nickname: "Squirty",
            height: 0.5,
            weight: 9.0,
            imageUrl: "https://example.com/squirtle.png"
        )
        context.insert(initialPokemon)
        try context.save()
        initialPokemon.nickname = "HeroSquirt"
        try context.save()
        let fetchDescriptor = FetchDescriptor<FavoritePokemon>()
        let fetchedPokemons = try context.fetch(fetchDescriptor)
        #expect(fetchedPokemons.first?.nickname == "HeroSquirt")
    }
}


