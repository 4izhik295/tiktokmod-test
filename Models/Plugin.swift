import Foundation

struct Plugin: Identifiable {
    let id: String
    let name: String
    let description: String
    var enabled: Bool
}