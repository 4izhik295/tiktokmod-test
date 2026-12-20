import SwiftUI

@MainActor
final class PluginManager: ObservableObject {
    @Published var plugins: [Plugin] = [
        Plugin(
            id: "amoled",
            name: "AMOLED Mode",
            description: "Pure black interface",
            enabled: true
        ),
        Plugin(
            id: "gradient",
            name: "Gradient Nicknames",
            description: "Gradient nickname styling",
            enabled: true
        ),
        Plugin(
            id: "autoscroll",
            name: "Auto Scroll",
            description: "Automatic feed navigation",
            enabled: false
        ),
        Plugin(
            id: "adblock",
            name: "AdBlock",
            description: "Ad filtering for supported content",
            enabled: false
        )
    ]

    func toggle(_ plugin: Plugin) {
        guard let index = plugins.firstIndex(
            where: { $0.id == plugin.id }
        ) else {
            return
        }

        plugins[index].enabled.toggle()
    }
}