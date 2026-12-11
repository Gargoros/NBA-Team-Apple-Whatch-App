//
//  DraftPlayerDetailView.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 09/12/2026.
//

import SwiftUI

struct DraftPlayerDetailView: View {

    var prospect: Prospect
    
    var body: some View {
        ScrollView {
            VStack {
                DraftPlayerDetailHeaderView(prospect: prospect)
                DraftPlayerDetailStatsView(prospect: prospect)
                DraftPlayerDetailInfoView(prospect: prospect)
            }
            .padding(.horizontal, 5)
        }
        .padding(.horizontal, 5)
    }
}

#Preview {
    DraftPlayerDetailView(prospect: MockDraftPreviewService.prospect)
}
