import SwiftUI

struct AppSettings: Codable {
    var accentHex: String = "#BB86FC"
    var amoled: Bool = true
    var adBlockEnabled: Bool = false
    var autoScroll: Bool = false
    var selectedRegion: String = "Germany"
    var gradientNickname: Bool = true
    var nickname: String = "MaterialUser"
    var customAppIcon: String = "Default"
}