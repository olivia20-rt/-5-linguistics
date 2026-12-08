import SwiftUI

struct ContentView: View {
    @State private var showSplash = true

    var body: some View {
        if showSplash {
            ZStack {
                AppBackgroundView()

                VStack {
                    Spacer()

                    VStack(spacing: 12) {
                        Text("Introduction to Linguistics")
                            .font(.system(.largeTitle, design: .serif))
                            .fontWeight(.bold)
                            .foregroundStyle(.brown)
                            .multilineTextAlignment(.center)

                        Text("探索人類語言的結構與奧秘")
                            .font(.subheadline)
                            .tracking(1.5)
                            .foregroundStyle(.brown.opacity(0.75))
                    }
                    .padding(.horizontal, 28)
                    .background {
                        ZStack {
                            // 內層微光底色
                            Circle()
                                .fill(.brown.opacity(0.05))
                                .frame(width: 315, height: 315)

                            // 圓圈（右上方留出缺口）
                            Circle()
                                .trim(from: 0.05, to: 0.95)
                                .stroke(
                                    .brown.opacity(0.55),
                                    style: StrokeStyle(
                                        lineWidth: 1.5,
                                        lineCap: .round
                                    )
                                )
                                .rotationEffect(.degrees(-45))
                                .frame(width: 320, height: 320)
                                .opacity(0.7)

                            // 圓圈缺口處點綴的星星
                            Image(systemName: "sparkle")
                                .font(.system(size: 34, weight: .light))
                                .foregroundStyle(.brown.opacity(0.8))
                                .offset(x: 112, y: -115)

                            Image(systemName: "sparkle")
                                .font(.system(size: 21, weight: .regular))
                                .foregroundStyle(.brown.opacity(0.55))
                                .offset(x: 132, y: -92)

                            Image(systemName: "sparkle")
                                .font(.system(size: 19, weight: .regular))
                                .foregroundStyle(.brown.opacity(0.45))
                                .offset(x: 92, y: -132)
                        }
                    }

                    Spacer()

                    // 進入主畫面按鈕
                    Button {
                        withAnimation(.easeInOut(duration: 0.35)) {
                            showSplash = false
                        }
                    } label: {
                        HStack(spacing: 8) {
                            Text("Start Exploring")
                                .fontWeight(.semibold)
                            Image(systemName: "arrow.right")
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 36)
                        .padding(.vertical, 15)
                        .background(.brown.opacity(0.5))

                        .clipShape(Capsule())
                        .shadow(color: .brown.opacity(0.22), radius: 8, y: 4)
                    }
                    .padding(.bottom, 52)
                }
                .padding()
            }
        } else {
            TabView {
                Tab("Intro", systemImage: "book.closed") {
                    IntroView()
                }

                Tab("Branches", systemImage: "list.bullet.indent") {
                    BranchesListView()
                }

                Tab("Linguists", systemImage: "person.2") {
                    LinguistsView()
                }
            }
            .tint(.brown)
        }
    }
}

#Preview {
    ContentView()
}
