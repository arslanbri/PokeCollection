import Foundation
import Combine

@MainActor
class PokeApi: ObservableObject {
    @Published var pokemonList: [PokemonListItem] = []
    let mock: Bool

    init(mock: Bool = false) {
        self.mock = mock
    }

    struct PokemonListItem: Identifiable {
        let id: Int
        let name: String
        let imageUrl: String
    }

    struct PokemonDetail {
        let id: Int
        let name: String
        let height: Double
        let weight: Double
        let imageUrl: String
    }
    func fetchPokemonList() async -> [PokemonListItem] {
        if mock {
            return [
                PokemonListItem(id: 25, name: "Pikachu", imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png"),
                PokemonListItem(id: 1, name: "Bulbasaur", imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png"),
                PokemonListItem(id: 4, name: "Charmander", imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/4.png"),
                PokemonListItem(id: 7, name: "Squirtle", imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/7.png")
            ]
        } else {
            do {
                let response = try await HttpApi.get(url: "\(HttpApi.pokeAPIBaseURL)/pokemon?limit=151")
                    as HttpApi.PokemonListResponse
                return response.results.enumerated().map { (index, result) in
                    PokemonListItem(
                        id: index + 1,
                        name: result.name.capitalized,
                        imageUrl: "\(HttpApi.pokeAPIImageBaseURL)/\(index + 1).png"
                    )
                }
            } catch {
                print("Error fetching Pokémon list: \(error)")
                return []
            }
        }
    }
    func fetchPokemonDetail(id: Int) async -> PokemonDetail? {
        if mock {
            return PokemonDetail(
                id: id,
                name: "Mockachu",
                height: 0.4,
                weight: 6.0,
                imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png"
            )
        } else {
            do {
                let detailResponse = try await HttpApi.get(url: "\(HttpApi.pokeAPIBaseURL)/pokemon/\(id)")
                    as HttpApi.PokemonDetailResponse
                
                return PokemonDetail(
                    id: detailResponse.id,
                    name: detailResponse.name.capitalized,
                    height: detailResponse.height / 10.0,
                    weight: detailResponse.weight / 10.0,
                    imageUrl: "\(HttpApi.pokeAPIImageBaseURL)/\(id).png"
                )
            } catch {
                print("Error fetching Pokémon details: \(error)")
                return nil
            }
        }
    }
}

