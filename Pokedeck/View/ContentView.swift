import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                SearchListView(api: PokeApi(mock: false))
                    .navigationTitle("Search")
            }
            .tabItem {
                Image(systemName: "magnifyingglass")
                Text("Search")
            }
            NavigationStack {
                FavoriteListView()
                    .navigationTitle("Favorites")   
            }
            .tabItem {
                Image(systemName: "star.fill")
                Text("Favorites")
            }
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: FavoritePokemon.self, configurations: config)
    
    container.mainContext.insert(
        FavoritePokemon(
            name: "Bulbasaur",
            greeting: "Pika",
            nickname:"Bulba",
            height:0.4,
            weight: 6,
            imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png"
        )
    )
    
    return ContentView()
        .modelContainer(container)
}

