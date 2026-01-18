//
//  MatchMarkers.swift
//  Code Breaker
//
//  Created by Geetansh Monga on 03/02/26.
//

import SwiftUI

enum Match {
    case nomatch
    case exact
    case inexact
}

struct MatchMarkers: View{
    var matches: [Match]
    
    var body: some View{
        HStack{
            VStack{
                Circle()
                Circle().strokeBorder(Color.primary, lineWidth: 3).aspectRatio(1, contentMode: ContentMode.fit)
            }
            VStack{
                Circle()
                Circle()
            }
        }
    }
    
    func matchMarker(peg: Int) -> some View {
        let exactCount: Int = matches.count(where: { match in match == Match.exact })
        let foundCount: Int = matches.count(where: { match in match != Match.nomatch })
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2).aspectRatio(1, contentMode: ContentMode.fit)
    }
}

#Preview {
    MatchMarkers(matches: [Match.exact, Match.inexact, Match.nomatch])
}
