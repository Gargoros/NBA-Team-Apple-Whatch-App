//
//  DraftList.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 09/12/2026.
//

import SwiftUI

struct DraftList: View {
    
    let data: DraftRound
    
    var body: some View {
        VStack(spacing: 10) {
            VStack(spacing: 0) {
                Text(data.round.uppercased())
                    .custom(font: .bold, size: 20)
                Divider()
                DraftRoundCardView(picks: data.picks)
            }
        }
        .navigationBarTitle(Text("By Round"))
    }
}

#Preview {
    DraftList(data: MockDraftPreviewService.draftRound)
}
