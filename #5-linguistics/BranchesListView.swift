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
            ZStack {
                AppBackgroundView()

                VStack(alignment: .leading, spacing: 0) {
                    List(branchesData) { branch in
                        NavigationLink {
                            BranchDetailView(branch: branch)
                        } label: {
                            HStack(spacing: 16) {
                                Image(systemName: branch.icon)
                                    .font(.title2)
                                    .foregroundStyle(.brown)
                                    .frame(width: 36)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(branch.title)
                                        .font(.headline)
                                    Text(branch.chineseTitle)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.vertical, 8)
                        }
                        .listRowBackground(Color.clear)
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .padding(.top, 12)
                    .frame(maxHeight: 330)

                    Spacer()

                    // 下方 SF Symbols 裝飾與提示字
                    VStack(spacing: 14) {
                        HStack(spacing: 28) {
                            Image(systemName: "waveform")
                            Image(systemName: "puzzlepiece.extension")
                            Image(systemName: "tree")
                            Image(systemName: "bubble.left.and.bubble.right")
                        }
                        .font(.title2)
                        .foregroundStyle(.brown.opacity(0.45))

                        Text("點擊任一分支查看定義與參考資源")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Core Branches")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
