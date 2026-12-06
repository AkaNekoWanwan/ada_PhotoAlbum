import SwiftUI

@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView().preferredColorScheme(.dark)
        }
    }
}

#Preview {
    ContentView().preferredColorScheme(.dark).frame(width: 393, height: 852)
}
