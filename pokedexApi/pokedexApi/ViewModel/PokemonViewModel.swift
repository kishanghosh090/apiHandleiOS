//
//  PokemonViewModel.swift
//  pokedexApi
//
//  Created by kishan rana ghosh on 20/11/25.
//

import SwiftUI
import Foundation
import Combine

class PokemonViewModel: ObservableObject {
    @Published var pokemon = [Pokemon]()
    var baseURL = "https://pokedex-bb36f.firebaseio.com/pokemon.json"
    init(){
        fetchData()
        print("pokemon from pokemon viewmodel")
    }
    
    
    func backgroundColo(forType type: String) -> UIColor {
        switch type{
            case "fire": return .orange
            case "poison": return .purple
            case "water": return .blue
            case "electric": return .yellow
            default : return .systemPink
        }
    }
    func fetchData(){
        guard let url = URL(string: baseURL) else{return}
        URLSession.shared.dataTask(with: url){
            (data, response, error) in
            
                guard let data = data?.parseData(removeString: "null,") else{return}
        
                guard let pokemon = try? JSONDecoder().decode([Pokemon].self,from: data) else {return}
            
                // store the data
                DispatchQueue.main.async {
                self.pokemon = pokemon
            }
        }.resume()
    }
}


extension Data{
    func parseData(removeString string: String) -> Data?{
        let dataAsString = String(data: self, encoding: .utf8)
        let parsedDataString = dataAsString?.replacingOccurrences(of: string, with: "")
        
        guard let data = parsedDataString?.data(using: .utf8) else{return nil}
        return data
    }
}
