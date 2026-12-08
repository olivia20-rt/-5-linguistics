//
//  LinguistDetailView.swift
//  #5-linguistics
//
//  Created by 115-1student20 on 2026/12/7.
//

import SwiftUI
import WebKit

struct LinguistDetailView: View {
    let linguist: Linguist

    var body: some View {
        ZStack {
            AppBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text(linguist.field)
                        .font(.headline)
                        .foregroundStyle(.brown)

                    Divider()

                    Text("學者簡介與貢獻")
                        .font(.headline)

                    Text(linguist.detailBio)
                        .font(.body)
                        .lineSpacing(6)

                    Text("代表理論與著作")
                        .font(.headline)
                        .padding(.top, 4)

                    ForEach(linguist.notableWorks, id: \.self) { work in
                        HStack {
                            Image(systemName: "book.closed.fill")
                                .foregroundStyle(.brown)
                            Text(work)
                        }
                    }

                    Divider()
                        .padding(.vertical, 6)

                    if let url = URL(string: linguist.wikiURL) {
                        NavigationLink {
                            WebView(url: url)
                                .navigationTitle(linguist.name)
                                .navigationBarTitleDisplayMode(.inline)
                        } label: {
                            HStack {
                                Image(systemName: "globe")
                                Text("查看維基百科完整介紹 (Wikipedia)")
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
                }
                .padding(.top, 32)
                .padding([.horizontal, .bottom])
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .navigationTitle(linguist.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
