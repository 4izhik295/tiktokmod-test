import SwiftUI

extension Color {
    init(hex: String) {
        let cleaned = hex.replacingOccurrences(
            of: "#",
            with: ""
        )

        let value = UInt64(cleaned, radix: 16) ?? 0xBB86FC

        self.init(
            .sRGB,
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255,
            opacity: 1
        )
    }
}

struct MaterialTheme {
    static let background = Color.black
    static let surface = Color(
        red: 0.10,
        green: 0.10,
        blue: 0.12
    )
    static let secondarySurface = Color(
        red: 0.15,
        green: 0.15,
        blue: 0.17
    )
}