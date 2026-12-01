//
//  BranchesListView.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI

struct BranchesListView: View {
    var body: some View {
        NavigationStack {
            List(branchesData) { branch in
                // 點擊後切換頁面並傳遞 branch 資料
                NavigationLink {
                    BranchDetailView(branch: branch)
                } label: {
                    HStack(spacing: 16) {
                        Image(systemName: branch.icon)
                            .font(.title2)
                            .foregroundStyle(.indigo)
                            .frame(width: 36)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(branch.title)
                                .font(.headline)
                            Text(branch.chineseTitle)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Core Branches") // Navigation Bar 標題
        }
    }
}

#Preview {
    BranchesListView()
}
