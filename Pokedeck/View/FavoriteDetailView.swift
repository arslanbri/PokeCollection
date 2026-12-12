import SwiftUI
import SwiftData

struct FavoriteDetailView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    let pokemon: FavoritePokemon

    @State private var showAlert = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                PokemonImageView(url: pokemon.imageUrl, size: 140)
                    .frame(maxWidth: .infinity)

                Divider()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Nickname: \(pokemon.nickname)")
                    Text("Greeting: \(pokemon.greeting)")

                    Divider()

                    Text("Name: \(pokemon.name)")
                    Text("Weight: \(String(format: "%.2f", pokemon.weight)) kg")
                    Text("Height: \(String(format: "%.2f", pokemon.height)) m")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
            }
            .padding()
        }
        .alert("Delete Pokémon?", isPresented: $showAlert) {
            Button("Delete", role: .destructive) {
                deletePokemon()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to delete this Pokémon from your Favorites?")
        }
        .navigationTitle(pokemon.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    showAlert = true
                }) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
        }
    }

    private func deletePokemon() {
        context.delete(pokemon)
        try? context.save()
        dismiss() 
    }
}

