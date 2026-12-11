//
//  DraftPlayerDetailInfoView.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 10/12/2026.
//

import SwiftUI

struct DraftPlayerDetailInfoView: View {
    
    var prospect: Prospect
    
    var body: some View {
        Group {
            HStack {
                VStack(alignment: .leading) {
                    Text("POSITION:")
                        .custom(font: .bold, size: 16)
                    Text(prospect.position)
                        .custom(font: .ultralight, size: 16)
                }
                Spacer()
            }
            HStack {
                VStack(alignment: .leading) {
                    Text("SCHOOL:")
                        .custom(font: .bold, size: 16)
                    Text(prospect.school)
                        .custom(font: .ultralight, size: 16)
                }
                Spacer()
            }
            HStack {
                VStack(alignment: .leading) {
                    Text("EXPERIENCE:")
                        .custom(font: .bold, size: 16)
                    Text(prospect.experience)
                        .custom(font: .ultralight, size: 16)
                }
                Spacer()
            }
            HStack {
                VStack(alignment: .leading) {
                    Text("BIRTHPLACE:")
                        .custom(font: .bold, size: 16)
                    Text(prospect.birthPlace)
                        .custom(font: .ultralight, size: 16)
                }
                Spacer()
            }
            HStack {
                VStack(alignment: .leading) {
                    Text("HT/WT:")
                        .custom(font: .bold, size: 16)
                    Text("\(prospect.height())/ \(prospect.weight())")
                        .custom(font: .ultralight, size: 16)
                }
                Spacer()
            }
            HStack {
                VStack(alignment: .leading) {
                    Text("ANALYSIS:")
                        .custom(font: .bold, size: 16)
                    Text(prospect.analysis)
                        .lineLimit(nil)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .custom(font: .ultralight, size: 14)
                }
                Spacer()
            }
        }
        .padding(.top, 10)
        .padding(.horizontal, 5)
    }
}

#Preview {
    DraftPlayerDetailInfoView(prospect: MockDraftPreviewService.prospect)
}
