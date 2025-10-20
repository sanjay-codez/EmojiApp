//
//  ContentView.swift
//  EmojiLover
//
//  Created by Sanjay Krishnan on 10/20/25.
//

import SwiftUI

enum Emoji: String, CaseIterable{
    case 😂, 😭, 🥀, 🤟
    
}


struct ContentView: View {
    
    @State var selection: Emoji = .😂
    var body: some View {
        VStack(spacing: 0) {
            Text("Current Emoji Below")
                .font(.system(size: 35, weight: .bold))
            
            
            Text(selection.rawValue)
                .font(.system(size: 150))
                .padding(.bottom, 20)
            
            Picker("Select Emoji",selection: $selection){
                ForEach(Emoji.allCases, id:    \.self){
                    emoji in Text(emoji.rawValue)
                }
            }
            .pickerStyle(.palette)
            .padding(.top, 0)
            .padding(.bottom, 0)
            
            
        }
    }
    
    
}

#Preview {
    ContentView()
}
