//
//  File.swift
//  pokedexApi
//
//  Created by kishan rana ghosh on 20/11/25.
//

import Foundation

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
