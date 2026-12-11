//
//  ContentView.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 09/12/2026.
//

import SwiftUI

struct ContentView: View {

    var body: some View {
        List {
            ForEach (draftData) { round in
                DraftRoundItemView(round: round)
            }
        }
        .listStyle(CarouselListStyle())
        .navigationTitle(Text("NBA Draft"))
    }
}

#Preview {
    ContentView()
}
