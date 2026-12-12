import Foundation

class HttpApi {
    private enum ApiError: Error {
        case invalidUrl
        case unexpectedStatusCode(Int)
        case connectionFailed
        case invalidJSON
    }

    static let pokeAPIBaseURL = "https://pokeapi.co/api/v2"
    static let pokeAPIImageBaseURL = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon"

struct PokemonListResponseItem: Decodable {
        let name: String
        let url: String
    }

struct PokemonListResponse: Decodable {
        let results: [PokemonListResponseItem]
    }

    public struct PokemonDetailResponse: Decodable {
        let id: Int
        let name: String
        let height: Double
        let weight: Double
    }

    public static func get<T: Decodable>(url: String) async throws -> T {
        guard let parsedUrl = URL(string: url) else {
            throw ApiError.invalidUrl
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: parsedUrl)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw ApiError.unexpectedStatusCode((response as? HTTPURLResponse)?.statusCode ?? -1)
            }
            
            do {
                return try JSONDecoder().decode(T.self, from: data)
            } catch {
                print("JSON Decoding Error: \(error)")
                throw ApiError.invalidJSON
            }
        } catch {
            print("Connection Error: \(error)")
            throw ApiError.connectionFailed
        }
    }

    public static func getPokemonList() async -> [PokeApi.PokemonListItem]? {
        do {
            let response = try await get(url: "\(pokeAPIBaseURL)/pokemon?limit=151") as PokemonListResponse
            
            return response.results.compactMap { pokemon in
                guard let id = getPokemonIdFromURL(url: pokemon.url) else { return nil }
                return PokeApi.PokemonListItem(
                    id: id,
                    name: pokemon.name.capitalized,
                    imageUrl: getPokemonImageURL(id: id)
                )
            }
        } catch {
            print("Error fetching Pokémon list: \(error)")
            return nil
        }
    }
    static func getPokemonIdFromURL(url: String) -> Int? {
        return Int(url.split(separator: "/").last ?? "")
    }

    static func getPokemonImageURL(id: Int) -> String {
        return "\(pokeAPIImageBaseURL)/\(id).png"
    }
}

