import SwiftUI
import SwiftData

struct FavoriteListView: View {
    @Environment(\.modelContext) private var context
    @Query var favoritePokemonList: [FavoritePokemon]

    var body: some View {
        NavigationStack {
            List {
                ForEach(favoritePokemonList) { pokemon in
                    NavigationLink(destination: FavoriteDetailView(pokemon: pokemon)) {
                        HStack(spacing: 16) {
                            PokemonImageView(url: pokemon.imageUrl, size: 100)
                            Text(pokemon.name)
                                .font(.headline)
                        }
                        .padding(.vertical, 8)
                    }
                }
                .onDelete(perform: deletePokemon)
            }
            .navigationTitle("Favorites")
        }
    }

    private func deletePokemon(at offsets: IndexSet) {
        for index in offsets {
            let pokemon = favoritePokemonList[index]
            context.delete(pokemon)
        }
        try? context.save()
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: FavoritePokemon.self, configurations: config)

    let samplePokemon = FavoritePokemon(
        name: "Pikachu",
        greeting: "Pika Pika",
        nickname: "Bulba",
        height: 0.4,
        weight: 6.0,
        imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png"
    )

    container.mainContext.insert(samplePokemon)

    return FavoriteListView().modelContainer(container)
}

