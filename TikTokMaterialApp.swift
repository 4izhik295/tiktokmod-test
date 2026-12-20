import SwiftUI

@main
struct TikTokMaterialApp: App {
    @StateObject private var settings = SettingsManager()
    @StateObject private var plugins = PluginManager()
    @StateObject private var downloads = VideoDownloadManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(settings)
                .environmentObject(plugins)
                .environmentObject(downloads)
                .preferredColorScheme(.dark)
        }
    }
}