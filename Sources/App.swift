import SwiftUI

@main
struct WasmdroidApp: App {
    var body: some Scene {
        WindowGroup {
            WebView(url: URL(string: "https://wasmdroid.dev/")!)
                .ignoresSafeArea()
                .background(Color.black)
                .statusBarHidden()
        }
    }
}
