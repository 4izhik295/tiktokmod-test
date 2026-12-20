import SwiftUI

struct MaterialCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(MaterialTheme.surface)
            .clipShape(
                RoundedRectangle(cornerRadius: 26)
            )
    }
}