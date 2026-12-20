import SwiftUI

struct FeedView: View {
    @EnvironmentObject var settings: SettingsManager

    var body: some View {
        NavigationStack {
            ZStack {
                MaterialTheme.background
                    .ignoresSafeArea()

                VStack(spacing: 20) {
                    Image(systemName: "play.rectangle.fill")
                        .font(.system(size: 65))
                        .foregroundStyle(
                            Color(hex: settings.settings.accentHex)
                        )

                    Text("TikTok Material")
                        .font(.largeTitle.bold())

                    Text("Your custom video experience")
                        .foregroundStyle(.secondary)

                    Text("Import your own videos in Downloads.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .multilineTextAlignment(.center)
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Text("FOR YOU")
                        .font(.caption.bold())
                        .foregroundStyle(
                            Color(hex: settings.settings.accentHex)
                        )
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}