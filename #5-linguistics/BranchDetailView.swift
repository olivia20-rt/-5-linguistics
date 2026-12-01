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
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Image(systemName: branch.icon)
                        .font(.largeTitle)
                        .foregroundStyle(.indigo)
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
                            .foregroundStyle(.indigo)
                        Text(concept)
                    }
                }
            }
            .padding()
        }
        .navigationTitle(branch.title)
    }
}

#Preview {
    NavigationStack {
        BranchDetailView(branch: branchesData[0])
    }
}
