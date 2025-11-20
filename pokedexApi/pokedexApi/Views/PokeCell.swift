//
//  PokeCell.swift
//  pokedexApi
//
//  Created by kishan rana ghosh on 20/11/25.
//

import SwiftUI
import Kingfisher
let samplePoke = Pokemon(id: 1, name: "text", imageUrl: "https://avatars.githubusercontent.com/u/129781766?v=4", type: "poison", weight: 12, height: 12, defense: 1, attack: 12, description: "")


let sampleVM = PokemonViewModel()

struct PokeCell: View {
    let pokemon: Pokemon
    let viewModel: PokemonViewModel
    var body: some View {
        ZStack(alignment: .center){
            VStack(alignment: .center){
                Text(pokemon.name.capitalized)
                    .font(.system(size: 20,weight: .semibold, design: .serif))
                    .padding(.top, 20)
                    .padding(.leading)
                
                HStack{
                    Text(pokemon.type.capitalized)
                        .font(.system(size: 16,weight: .medium, design: .serif))
                        .foregroundStyle(Color.black)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .overlay{
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 100, height: 24)
                        }
                    
                    KFImage(URL(string: pokemon.imageUrl))
                        .resizable()
                        .scaledToFit()
                        .frame(width: 68, height: 68)
                        .cornerRadius(10)
                        .padding([.bottom, .trailing], 4)
                }
            }
        }.background(Color(viewModel.backgroundColo(forType: pokemon.type))).opacity(0.4)
            .clipShape(RoundedRectangle(cornerRadius: 30))
            .padding(.all, 6)
            .clipShape(RoundedRectangle(cornerRadius: 30))
            .shadow(color: .black, radius: 8, x: 8, y: 8)
    }
}

#Preview {
    PokeCell(pokemon: samplePoke, viewModel: sampleVM)
}
