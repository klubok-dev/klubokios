import SwiftUI

@main
struct KlubokIOSApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    private let prompts = ["给未来的自己写一句鼓励", "用三种颜色画一只外星猫", "和身边的人交换一个小秘密", "把今天最普通的瞬间拍成电影海报"]
    @State private var prompt = "给未来的自己写一句鼓励"

    var body: some View {
        ZStack {
            Color(red: 1, green: 0.97, blue: 0.94).ignoresSafeArea()
            VStack(spacing: 22) {
                Text("🧶  KlubokIOS").font(.largeTitle.bold())
                Text("今天，和生活绕一圈").font(.title3)
                Text(prompt).font(.title2.weight(.medium)).multilineTextAlignment(.center)
                    .padding(28).frame(maxWidth: .infinity).background(.white.opacity(0.8), in: RoundedRectangle(cornerRadius: 24))
                Button("抛出一个小冒险") { prompt = prompts.randomElement()! }
                    .buttonStyle(.borderedProminent).tint(Color(red: 0.91, green: 0.36, blue: 0.46))
            }.padding(28)
        }
    }
}
