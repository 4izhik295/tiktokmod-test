import SwiftUI

@MainActor
final class SettingsManager: ObservableObject {
    @Published var settings: AppSettings {
        didSet {
            save()
        }
    }

    init() {
        if let data = UserDefaults.standard.data(
            forKey: "app_settings"
        ),
        let saved = try? JSONDecoder().decode(
            AppSettings.self,
            from: data
        ) {
            settings = saved
        } else {
            settings = AppSettings()
        }
    }

    func save() {
        guard let data = try? JSONEncoder().encode(settings) else {
            return
        }

        UserDefaults.standard.set(data, forKey: "app_settings")
    }

    func reset() {
        settings = AppSettings()
    }
}