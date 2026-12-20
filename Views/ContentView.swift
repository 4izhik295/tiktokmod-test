import SwiftUI

struct ContentView: View {
    @EnvironmentObject var settings: SettingsManager

    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            FeedView()
                .tabItem {
                    Label("For You", systemImage: "play.rectangle")
                }
                .tag(0)

            DownloadsView()
                .tabItem {
                    Label("Downloads", systemImage: "arrow.down.circle")
                }
                .tag(1)

            PluginsView()
                .tabItem {
                    Label("Plugins", systemImage: "puzzlepiece")
                }
                .tag(2)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "slider.horizontal.3")
                }
                .tag(3)
        }
        .tint(Color(hex: settings.settings.accentHex))
        .background(.black)
    }
}