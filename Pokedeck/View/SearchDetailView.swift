import SwiftUI
import SwiftData

struct SearchDetailView: View {
    let pokemonId: Int
    let api: PokeApi

    @State private var pokemonDetail: PokeApi.PokemonDetail?
    @State private var nickname: String = ""
    @State private var greeting: String = ""

    @Environment(\.modelContext) private var context

    var body: some View {
        VStack {
            if let detail = pokemonDetail {
                PokemonImageView(url: detail.imageUrl, size: 140)
                    .padding()

                Divider()

                VStack(alignment: .leading, spacing: 10) {
                    Text("Name: \(detail.name)")
                        .font(.headline)
                    Text("Weight: \(String(format: "%.2f", detail.weight)) kg")
                    Text("Height: \(String(format: "%.2f", detail.height)) m")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 20)

                Divider()

                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading) {
                        Text("Nickname:")
                            .font(.subheadline)
                        TextField("Add Nickname", text: $nickname)
                            .textFieldStyle(.plain)
                    }
                    Divider()

                    VStack(alignment: .leading) {
                        Text("Greeting:")
                            .font(.subheadline)
                        TextField("Add Greeting", text: $greeting)
                            .textFieldStyle(.plain)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 20)
                Divider()
                Button(action: {
                    addPokemonToFavorites(detail: detail)
                }) {
                    Text("Add to Favorites")
                        .font(.headline)
                }
                .padding(.top, 30)
            } else {
                ProgressView("Loading...")
                    .padding(.top, 50)
            }
            Spacer()
        }
        .navigationTitle("Pokémon Details")
        .onAppear {
            Task {
                pokemonDetail = await api.fetchPokemonDetail(id: pokemonId)
            }
        }
    }

    private func addPokemonToFavorites(detail: PokeApi.PokemonDetail) {
        let favoritePokemon = FavoritePokemon(
            name: detail.name,
            greeting: greeting.isEmpty ? "Hi!" : greeting,
            nickname: nickname.isEmpty ? detail.name : nickname,
            height: detail.height,
            weight: detail.weight,
            imageUrl: detail.imageUrl
        )
        context.insert(favoritePokemon)
        try? context.save()
    }
}

