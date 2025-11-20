import SwiftUI
import Kingfisher //

// Your Pokemon model (included for context, assuming it's in a separate file)
/*
struct Pokemon: Decodable, Identifiable{
    let id: Int
    let name: String
    let imageUrl: String
    let type: String
    let weight: Int
    let height: Int
    let defense: Int
    let attack: Int
    let description: String
}
*/

struct PokemonDetailView: View {

    let pokemon: Pokemon
   

    var body: some View {
        ScrollView {
            VStack {
              
                KFImage(URL(string: pokemon.imageUrl))
                    .resizable()
                    .placeholder {
                        ProgressView()
                    }
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 4))
                    .shadow(color: .pink.opacity(0.5),radius: 10,)
                    .padding(.top, 20)

             
                Text(pokemon.name.capitalized)
                    .font(.largeTitle)
                    .bold()
                    .padding(.top, 10)

                Text(pokemon.type.capitalized)
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .padding(.bottom, 20)
                
               
                VStack(alignment: .leading, spacing: 10) {
                    Divider()
                    
                    DetailRow(title: "Attack", value: "\(pokemon.attack)")
                    DetailRow(title: "Defense", value: "\(pokemon.defense)")
                    DetailRow(title: "Height", value: "\(pokemon.height) cm")
                    DetailRow(title: "Weight", value: "\(pokemon.weight) kg")
                    
                    Divider()
                    
                   
                    Text("Description")
                        .font(.title2)
                        .bold()
                        .padding(.top, 10)
                    
                    Text(pokemon.description)
                        .font(.body)
                        .foregroundColor(.primary)
                        .lineLimit(nil)
                }
                .padding(.horizontal)

                Spacer()
            }
            .navigationTitle(pokemon.name.capitalized)
            .navigationBarTitleDisplayMode(.inline) // A cleaner title display
        }
    }
}

// A reusable view for displaying single stat rows
struct DetailRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .bold()
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .foregroundColor(.primary)
        }
    }
}

// MARK: - Preview
/*
#Preview {
    // Sample data for the preview
    let samplePokemon = Pokemon(
        id: 1,
        name: "bulbasaur",
        imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png",
        type: "grass",
        weight: 69,
        height: 7,
        defense: 49,
        attack: 49,
        description: "A strange seed was planted on its back at birth. The plant sprouts and grows with this Pokémon."
    )
    
    return NavigationStack {
        PokemonDetailView(pokemon: samplePokemon)
    }
}
*/
