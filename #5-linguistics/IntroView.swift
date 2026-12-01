//
//  IntroView.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI

struct IntroView: View {
    var body: some View {
        NavigationStack {
            VStack {
                // 使用 TabView + .page 製作水平滑動分頁
                TabView {
                    // 第一頁：核心定義
                    IntroCardView(
                        icon: "globe.americas.fill",
                        title: "What is Linguistics?",
                        subtitle: "語言的科學研究",
                        description:
                            "語言學不只是「學很多種外語」，而是用科學的方法分析人類語言的結構、聲音、意義，以及大腦如何運作語言。"
                    )

                    // 第二頁：微觀到宏觀
                    IntroCardView(
                        icon: "magnifyingglass",
                        title: "From Sound to Meaning",
                        subtitle: "從聲音到社會文化",
                        description:
                            "從最小單位的語音（Phonetics）、單字結構（Morphology）、句子排列（Syntax），一路延伸到語意與社會語言學。"
                    )

                    // 第三頁：現代應用
                    IntroCardView(
                        icon: "cpu",
                        title: "Linguistics & AI",
                        subtitle: "語言學與現代科技",
                        description:
                            "現代的自然語言處理（NLP）與大型語言模型（LLM），背後都建立在語言學對語法與語意的深度解析之上。"
                    )
                }
                .tabViewStyle(.page(indexDisplayMode: .always))  // 顯示底部圓點指示器
                .indexViewStyle(.page(backgroundDisplayMode: .always))
            }
            .navigationTitle("Linguistics Intro")  // Navigation Bar 標題
        }
    }
}

// 抽離出來的卡片小元件，讓版面更乾淨
struct IntroCardView: View {
    let icon: String
    let title: String
    let subtitle: String
    let description: String

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: icon)
                .font(.system(size: 70))
                .foregroundStyle(.indigo)

            Text(title)
                .font(.title)
                .fontWeight(.bold)

            Text(subtitle)
                .font(.headline)
                .foregroundStyle(.secondary)

            Text(description)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 30)
                .lineSpacing(6)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: 420)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .padding(.horizontal, 24)
    }
}
#Preview {
    IntroView()
}
