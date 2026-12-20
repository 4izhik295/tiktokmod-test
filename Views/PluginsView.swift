import SwiftUI

struct PluginsView: View {
    @EnvironmentObject var plugins: PluginManager
    @EnvironmentObject var settings: SettingsManager

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(plugins.plugins) { plugin in
                        MaterialCard {
                            HStack(spacing: 14) {
                                Image(systemName: "puzzlepiece.extension.fill")
                                    .font(.title2)
                                    .foregroundStyle(
                                        Color(hex: settings.settings.accentHex)
                                    )

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(plugin.name)
                                        .font(.headline)

                                    Text(plugin.description)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Toggle(
                                    "",
                                    isOn: Binding(
                                        get: {
                                            plugins.plugins.first(
                                                where: { $0.id == plugin.id }
                                            )?.enabled ?? false
                                        },
                                        set: { _ in
                                            plugins.toggle(plugin)
                                        }
                                    )
                                )
                                .labelsHidden()
                            }
                        }
                    }

                    Text("Only trusted, locally registered plugins are supported.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding()
                }
                .padding()
            }
            .background(MaterialTheme.background)
            .navigationTitle("Plugins")
        }
        .preferredColorScheme(.dark)
    }
}