//
//  IntroView.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI

struct IntroView: View {
    @State private var currentPage = 0

    private let cards:
        [(icon: String, title: String, subtitle: String, description: String)] =
            [
                (
                    icon: "globe.americas.fill",
                    title: "What is Linguistics?",
                    subtitle: "語言的科學研究",
                    description:
                        "語言學不只是「學很多種外語」，而是用科學的方法分析人類語言的結構、聲音、意義，以及大腦如何運作語言。"
                ),
                (
                    icon: "magnifyingglass",
                    title: "From Sound to Meaning",
                    subtitle: "從聲音到社會文化",
                    description:
                        "從最小單位的語音（Phonetics）、單字結構（Morphology）、句子排列（Syntax），一路延伸到語意與社會語言學。"
                ),
                (
                    icon: "cpu",
                    title: "Linguistics & AI",
                    subtitle: "語言學與現代科技",
                    description:
                        "現代的自然語言處理（NLP）與大型語言模型（LLM），背後都建立在語言學對語法與語意的深度解析之上。"
                ),
            ]

    var body: some View {
        ZStack {
            AppBackgroundView()

            TabView(selection: $currentPage) {
                ForEach(cards.indices, id: \.self) { index in
                    let item = cards[index]
                    IntroCardView(
                        icon: item.icon,
                        title: item.title,
                        subtitle: item.subtitle,
                        description: item.description,
                        canGoBack: currentPage > 0,
                        canGoForward: currentPage < cards.count - 1,
                        onBack: {
                            withAnimation {
                                if currentPage > 0 { currentPage -= 1 }
                            }
                        },
                        onForward: {
                            withAnimation {
                                if currentPage < cards.count - 1 {
                                    currentPage += 1
                                }
                            }
                        }
                    )
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
    }
}

struct IntroCardView: View {
    let icon: String
    let title: String
    let subtitle: String
    let description: String
    let canGoBack: Bool
    let canGoForward: Bool
    let onBack: () -> Void
    let onForward: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            // 1. 上半部：圖示 + 主標題 + 副標題
            VStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 62))
                    .foregroundStyle(.brown)

                Text(title)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)

                Text(subtitle)
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }

            // 2. 下半部：左箭頭 + 說明文字 + 右箭頭
            HStack(alignment: .center, spacing: 8) {
                Button(action: onBack) {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(.brown)
                        .frame(width: 30, height: 44)
                }
                .disabled(!canGoBack)
                .opacity(canGoBack ? 1.0 : 0.25)

                Text(description)
                    .font(.title3)
                    .multilineTextAlignment(.center)
                    .lineSpacing(7)
                    .frame(maxWidth: .infinity, minHeight: 130)

                Button(action: onForward) {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(.brown)
                        .frame(width: 30, height: 44)
                }
                .disabled(!canGoForward)
                .opacity(canGoForward ? 1.0 : 0.25)
            }
            .padding(.horizontal, 28)
        }
    }
}
