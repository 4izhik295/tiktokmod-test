import SwiftUI

struct AccentColorPicker: View {
    @EnvironmentObject var settings: SettingsManager

    private let colors = [
        "#BB86FC",
        "#6750A4",
        "#FF4081",
        "#00BCD4",
        "#4CAF50",
        "#FF9800",
        "#FFFFFF"
    ]

    var body: some View {
        HStack(spacing: 14) {
            ForEach(colors, id: \.self) { hex in
                Circle()
                    .fill(Color(hex: hex))
                    .frame(width: 32, height: 32)
                    .overlay {
                        if settings.settings.accentHex == hex {
                            Image(systemName: "checkmark")
                                .font(.caption.bold())
                                .foregroundStyle(.black)
                        }
                    }
                    .onTapGesture {
                        withAnimation(.spring()) {
                            settings.settings.accentHex = hex
                        }
                    }
            }
        }
    }
}