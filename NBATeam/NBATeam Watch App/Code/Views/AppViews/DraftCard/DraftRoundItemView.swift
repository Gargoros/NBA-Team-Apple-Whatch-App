//
//  DraftRoundItemView.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 09/12/2026.
//

import SwiftUI

struct DraftRoundItemView: View {
    let round: DraftRound
    
    var body: some View {
        NavigationLink(destination: DraftList(data: round)) {
            ZStack {
                Image(.draftMenuBackground)
                    .resizable()
                
                VStack(spacing: -15) {
                    Text(round.headline.uppercased())
                        .custom(font: .bold, size: 16)
                    Text(round.subheadline.uppercased())
                        .custom(font: .ultralight, size: 70)
                }
                .offset(x: -10, y: 10)
            }
        }
        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
        .listRowBackground(background)
    }
    var background: some View {
        Rectangle().fill(Color(.cardBackground))
    }
}

#Preview {
    DraftRoundItemView(round: MockDraftPreviewService.draftRound)
}
