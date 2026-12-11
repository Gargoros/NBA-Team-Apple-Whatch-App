//
//  DraftPlayerDetailHeaderView.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 10/12/2026.
//

import SwiftUI

struct DraftPlayerDetailHeaderView: View {
    
    var prospect: Prospect
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(spacing: -35) {
                HStack(alignment: .top, spacing: 0) {
                    Text("\(prospect.round)")
                        .custom(font: .ultralight, size: 19)
                        .offset(x: -2, y: 15)
                    Text(String(format: "%02d", prospect.draftPosition))
                        .custom(font: .bold, size: 70)
                    Spacer()
                }
                .offset(y: -17)
                
                VStack(spacing: -1) {
                    HStack(spacing: 0) {
                        Image(prospect.team.name.lowercased())
                            .offset(x: 25)
                        Image(prospect.image)
                            .offset(x: -10, y: -25)
                    }
                    .frame(height: 58)
                    .frame(minWidth: 0, maxWidth: .infinity)
                    .background(Color.pelicans)
                    
                    VStack(spacing: -5) {
                        Text(prospect.firstName.uppercased())
                            .custom(font: .ultralight, size: 13)
                        Text(prospect.lastName.uppercased())
                            .custom(font: .bold, size: 20)
                    }
                    .frame(minWidth: 0, maxWidth: .infinity)
                    .background(Color.white)
                    .foregroundStyle(.black)
                }
            }
        }
    }
}

#Preview {
    DraftPlayerDetailHeaderView(prospect: MockDraftPreviewService.prospect)
}
