//
//  SpalashScreenView.swift
//  splashScreen
//
//  Created by kishan rana ghosh on 16/11/25.
//

import SwiftUI

struct SpalashScreenView: View {
    @State var isActive: Bool = false
    @State private var size = 0.7
    @State private var oppacity = 0.4
    
    var body: some View {
        if isActive {
            ContentView()
        }else{
            VStack {
                VStack{
                    Image("mascot")
                    Text("LearnCodeOnline")
                        .font(.system(size: 40))
                        .foregroundStyle(.black)
                        .opacity(0.5)
                }
            }
            .scaleEffect(size)
            .opacity(oppacity)
            .onAppear{
                withAnimation(.easeIn(duration: 1.0)){
                    self.size = 1.1
                    self.oppacity = 1.0
                }
            }.onAppear{
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5){
                    withAnimation(.easeInOut(duration: 1.3)){
                        self.isActive.toggle()
                    }
                }
            }
        }
    }
}

#Preview {
    SpalashScreenView()
}
