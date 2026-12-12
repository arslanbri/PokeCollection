import SwiftUI

struct SearchListView: View {
    var api: PokeApi

    @State private var searchText: String = ""
    @State private var allPokemonList: [PokeApi.PokemonListItem] = []
    @State private var filteredPokemonList: [PokeApi.PokemonListItem] = []

    var body: some View {
        VStack {
            TextField("Search Pokémon...", text: $searchText)
                .padding(8)
                .background(.thinMaterial)
                .cornerRadius(10.0)
                .padding(.horizontal, 16)
                .onChange(of: searchText) { newValue in
                    filterPokemonList(searchText: newValue)
                }

            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    ForEach(filteredPokemonList, id: \.name) { pokemon in
                        NavigationLink(destination: SearchDetailView(pokemonId: pokemon.id, api: api)) {
                            VStack {
                                PokemonImageView(url: pokemon.imageUrl, size: 100)
                                Text(pokemon.name)
                                    .font(.headline)
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .navigationTitle("Overview")
        .onAppear {
            Task {
                let pokemonList = await api.fetchPokemonList()
                allPokemonList = pokemonList
                filteredPokemonList = pokemonList
            }
        }
    }
    private func filterPokemonList(searchText: String) {
        if searchText.isEmpty {
            filteredPokemonList = allPokemonList
        } else {
            filteredPokemonList = allPokemonList.filter {
                $0.name.lowercased().contains(searchText.lowercased())
            }
        }
    }
}

