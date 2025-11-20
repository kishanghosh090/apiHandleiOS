//
//  ContentView.swift
//  breakingBadApi
//
//  Created by kishan rana ghosh on 20/11/25.
//

import SwiftUI

// breakingbadapi.com/api/characters/1
struct Info: Codable {
    var char_id: Int
    var birthday: String
    var status: String
    var appearance: [Int]
    var nickname: String
    var portrayed: String
    var name: String
}

struct ContentView: View {
    @State private var infos = [Info]()
    var body: some View {
        NavigationView{
            List(infos, id:  \.char_id){info in
                ScrollView(.vertical){
                    Text("Name: \(info.name)")
                    Text("Appearance \(info.appearance.count)")
                }
                
            }.task {
                await fetchData()
            }
        }.navigationTitle("Breaking Bad")
    }
    
    func getAllData() async throws -> [Info] {
        var infos: [Info] = []
        var id: Int = 1;
        
        while id <= 10 {
           
            guard let url = URL(string: "https://www.breakingbadapi.com/api/characters/\(id)") else {
                throw URLError(.badURL)
            }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            
          
            let decodedResponse = try JSONDecoder().decode(Info.self, from: data)
            infos.append(decodedResponse)
            
            id = id + 1
        }
        
        return infos
    }

    // create URL and fetch data
    func fetchData() async{
        do{
            let infos: [Info] =  try await getAllData()
            self.infos = infos
        }catch{
            print("failed to load ")
        }
        
    }
}



#Preview {
    ContentView()
}
