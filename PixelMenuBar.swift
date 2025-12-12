import SwiftUI

struct PixelMenuBar: View {
    var body: some View {
        HStack(spacing: 16) {
            Text("File")
            Text("Tools")
            Text("Retro")
            Text("Help")
        }
        .font(.system(size: 11))
        .padding(6)
        .background(Color.gray.opacity(0.35))
    }
}
