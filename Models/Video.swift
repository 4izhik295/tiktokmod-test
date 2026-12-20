import Foundation

struct Video: Identifiable {
    let id = UUID()
    let title: String
    let filename: String
    let date: Date
}