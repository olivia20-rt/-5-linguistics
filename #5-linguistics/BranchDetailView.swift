//
//  BranchDetailView.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI

struct BranchDetailView: View {
    let branch: LinguisticsBranch

    var body: some View {
        ZStack {
            AppBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Image(systemName: branch.icon)
                            .font(.largeTitle)
                            .foregroundStyle(.brown)
                        Text(branch.chineseTitle)
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    }

                    Text("核心定義")
                        .font(.headline)
                    Text(branch.summary)
                        .font(.body)
                        .lineSpacing(6)

                    Divider()

                    Text("關鍵概念 (Key Concepts)")
                        .font(.headline)

                    ForEach(branch.keyConcepts, id: \.self) { concept in
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.brown)
                            Text(concept)
                        }
                    }

                    Divider()
                        .padding(.vertical, 6)

                    NavigationLink {
                        BranchResourcesView(branch: branch)
                    } label: {
                        HStack {
                            Image(systemName: "book.pages")
                            Text("參考資源 (Learning Resources)")
                                .fontWeight(.semibold)
                            Spacer()
                            Image(systemName: "arrow.right")
                        }
                        .foregroundStyle(.white)
                        .padding()
                        .background(.brown)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding(.top, 32)
                .padding([.horizontal, .bottom])
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .navigationTitle(branch.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
