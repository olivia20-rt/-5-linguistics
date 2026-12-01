import SwiftUI
import Playgrounds



struct ContentView: View {
    var body: some View {
        TabView {
            // 左邊 Tab：語言學簡介
            Tab("Intro", systemImage: "book.closed") {
                IntroView()
            }
            
            // 中間 Tab：三大核心分支 List
            Tab("Branches", systemImage: "list.bullet.indent") {
                BranchesListView()
            }
            
            // 右邊 Tab：語言學家介紹
            Tab("Linguists", systemImage: "person.2") {
                LinguistsView()
            }
        }
        .tint(.indigo) // 統一主題色
    }
}

#Playground {
    _ = 1 + 2
}
