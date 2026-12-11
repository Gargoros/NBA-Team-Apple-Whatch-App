//
//  DraftPlayerDetailStatsView.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 10/12/2026.
//

import SwiftUI

struct DraftPlayerDetailStatsView: View {
    
    var prospect: Prospect
    
    var body: some View {
        HStack {
            ForEach(prospect.stats) { stat in
                HStack {
                    Spacer(minLength: 4)
                    VStack {
                        Text(stat.name)
                            .custom(font: .bold, size: 12)
                            .offset(y: 1)
                        Text(stat.value)
                            .custom(font: .ultralight, size: 18)
                    }
                    .background(Image(.statBgSmall))
                    Spacer(minLength: 4)
                }
            }
        }
        .padding(.top, 10)
        .padding(.horizontal, 5)
    }
}

#Preview {
    DraftPlayerDetailStatsView(prospect: MockDraftPreviewService.prospect)
}
