import SwiftUI

struct PokemonImageView: View {
    let url: String
    let size: CGFloat

    init(url: String, size: CGFloat = 140) {
        self.url = url
        self.size = size
    }

    var body: some View {
        ZStack {
        
            Circle()
                .fill(Color.gray.opacity(0.2))
                .frame(width: 100, height:  100)

            AsyncImage(url: URL(string: url)) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: size, height: size)
                        .clipShape(Circle())
                case .failure:
                    Circle()
                        .fill(Color.red)
                        .frame(width: size, height: size)
                    
                case .empty:
                    ProgressView()
                        .frame(width: size, height: size)
                @unknown default:
                    EmptyView()
                }
            }
        }
    }
}

struct PokemonImageView_Previews: PreviewProvider {
    static var previews: some View {
        PokemonImageView(
            url: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png",
            size: 140
        )
    }
}

