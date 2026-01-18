//
//  ContentView.swift
//  Code Breaker
//
//  Created by Geetansh Monga on 19/01/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack{
            pegs(colors: [Color.green, Color.blue, Color.red, Color.blue])
            Divider().scaleEffect(x: 1, y: 5)
            pegs(colors: [Color.green, Color.blue, Color.red, Color.green])
            Divider().scaleEffect(x: 1, y: 5)
            pegs(colors: [Color.green, Color.blue, Color.red, Color.blue])
        }.padding(20)
    }
    
    func pegs(colors: Array<Color>) -> some View {
           HStack{
               ForEach(colors, id: \.self) {
                   color in RoundedRectangle(cornerRadius:10).foregroundStyle(color).aspectRatio(1, contentMode: ContentMode.fit)
               }
               MatchMarkers(matches: [Match.exact, Match.inexact, Match.inexact, Match.nomatch])
        }
    }
}

#Preview {
    ContentView()
}
