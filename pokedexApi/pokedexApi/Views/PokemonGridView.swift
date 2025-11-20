//
//  PokemonGridView.swift
//  pokedexApi
//
//  Created by kishan rana ghosh on 20/11/25.
//

import SwiftUI

struct PokemonGridView: View {
    // gridItems for lazy grid view
      private let gridItems = [GridItem(.flexible()), GridItem(.flexible())]
      
      // object for view model
      @ObservedObject var viewModel = PokemonViewModel()

    var body: some View {
        NavigationView{
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.green.opacity(0.2), Color.pink.opacity(0.3)]), startPoint: .topLeading, endPoint: .bottomTrailing)
                    .edgesIgnoringSafeArea(.all)
                
                ScrollView{
                    LazyVGrid(columns: gridItems, spacing: 16){
                        ForEach(viewModel.pokemon){
                            poke in
                            NavigationLink {
                                PokemonDetailView(pokemon: poke)
                            } label: {
                                PokeCell(pokemon: poke, viewModel: viewModel)
                            }
                            
                            
                        }
                    }
                }
            }}
    }
}

#Preview {
    PokemonGridView()
}
