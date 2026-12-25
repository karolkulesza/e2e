import SwiftUI

struct ContentView: View {
  @State private var picked = "none"

  var body: some View {
    VStack {
      Menu {
        Button("By name") { picked = "name" }
      } label: {
        Image(systemName: "ellipsis.circle")
      }
      .accessibilityLabel("Options")

      List {
        Menu("Export") {
          Button("As PDF") { picked = "pdf" }
        }
        .accessibilityIdentifier("export-menu")
        Text(picked).accessibilityIdentifier("picked")
      }
    }
  }
}

@main struct MenuLab: App {
  var body: some Scene { WindowGroup { ContentView() } }
}
