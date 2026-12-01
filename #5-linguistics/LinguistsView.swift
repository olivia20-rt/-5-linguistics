//
//  LinguistsView.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI
import WebKit

struct LinguistsView: View {
    var body: some View {
        NavigationStack {
            List(linguistsData) { linguist in
                NavigationLink {
                    // 點擊後直接顯示維基百科網頁
                    if let url = URL(string: linguist.wikiURL) {
                        WebView(url: url)
                            .navigationTitle(linguist.name)
                            .navigationBarTitleDisplayMode(.inline)
                    }
                } label: {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(linguist.name)
                            .font(.headline)
                        Text(linguist.contribution)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Famous Linguists")
        }
    }
}

#Preview {
    LinguistsView()
}

