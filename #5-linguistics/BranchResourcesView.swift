//
//  BranchResourcesView.swift
//  #5-linguistics
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI
import WebKit

struct BranchResourcesView: View {
    let branch: LinguisticsBranch

    var body: some View {
        ZStack {
            AppBackgroundView()

            List(branch.resources) { resource in
                if let destination = URL(string: resource.url) {
                    NavigationLink {
                        WebView(url: destination)
                            .navigationTitle(resource.title)
                            .navigationBarTitleDisplayMode(.inline)
                    } label: {
                        HStack(spacing: 14) {
                            Image(systemName: resource.icon)
                                .font(.title2)
                                .foregroundStyle(.brown)
                                .frame(width: 32)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(resource.title)
                                    .font(.headline)
                                Text(resource.type)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .padding(.top, 12)
        }
        .navigationTitle("\(branch.title) Resources")
        .navigationBarTitleDisplayMode(.inline)
    }
}
