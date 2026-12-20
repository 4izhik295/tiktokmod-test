import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settings: SettingsManager

    private let regions = [
        "Germany",
        "United States",
        "United Kingdom",
        "France",
        "Japan",
        "Global"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {

                    MaterialCard {
                        VStack(alignment: .leading, spacing: 16) {
                            Label("Appearance", systemImage: "paintpalette")

                            AccentColorPicker()

                            Toggle(
                                "AMOLED Black",
                                isOn: $settings.settings.amoled
                            )

                            Toggle(
                                "Gradient Nicknames",
                                isOn: $settings.settings.gradientNickname
                            )
                        }
                    }

                    MaterialCard {
                        VStack(alignment: .leading, spacing: 16) {
                            Label("Features", systemImage: "sparkles")

                            Toggle(
                                "AdBlock",
                                isOn: $settings.settings.adBlockEnabled
                            )

                            Toggle(
                                "Auto Scroll",
                                isOn: $settings.settings.autoScroll
                            )

                            Text(
                                "These settings apply to supported features " +
                                "inside this application."
                            )
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        }
                    }

                    MaterialCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Label("Region preference", systemImage: "globe")

                            Picker(
                                "Preferred region",
                                selection: $settings.settings.selectedRegion
                            ) {
                                ForEach(regions, id: \.self) { region in
                                    Text(region).tag(region)
                                }
                            }

                            Text(
                                "This changes the app's local preference, " +
                                "not your TikTok account region."
                            )
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        }
                    }

                    MaterialCard {
                        Button(role: .destructive) {
                            settings.reset()
                        } label: {
                            Label("Reset settings", systemImage: "arrow.counterclockwise")
                        }
                    }
                }
                .padding()
            }
            .background(MaterialTheme.background)
            .navigationTitle("Settings")
        }
        .preferredColorScheme(.dark)
    }
}