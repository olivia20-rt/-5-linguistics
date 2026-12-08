//
//  LinguistsView.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI

struct LinguistsView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AppBackgroundView()

                List(linguistsData) { linguist in
                    NavigationLink {
                        LinguistDetailView(linguist: linguist)
                    } label: {
                        HStack(spacing: 14) {
                            Image(systemName: "person.text.rectangle")
                                .font(.title2)
                                .foregroundStyle(.brown)
                                .frame(width: 34)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(linguist.name)
                                    .font(.headline)
                                Text(linguist.field)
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
            }
            .navigationTitle("Key Linguists")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
