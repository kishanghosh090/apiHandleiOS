//
//  ContentView.swift
//  splashScreen
//
//  Created by kishan rana ghosh on 16/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            ZStack{
                Color.black
                    .ignoresSafeArea()
                Text("hello from chai code")
                    .foregroundStyle(Color.white)
                    .font(.system(size: 30))
                    .bold()
                    .padding()
            }
        }
        
    }  
}

#Preview {
    ContentView()
}
